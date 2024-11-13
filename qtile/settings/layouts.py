# Antonio Sarosi
# https://youtube.com/c/antoniosarosi
# https://github.com/antoniosarosi/dotfiles

from libqtile.layout.floating import Floating
from libqtile.layout.xmonad import MonadTall, MonadWide
from libqtile.layout.bsp import Bsp
from libqtile.layout.matrix import Matrix
from libqtile.layout.max import Max
from libqtile.layout.columns import Columns
from libqtile.layout.tile import Tile
from libqtile.layout.ratiotile import RatioTile
from libqtile.layout.tree import TreeTab
from libqtile.layout.verticaltile import VerticalTile
from libqtile.layout.zoomy import Zoomy
from libqtile.config import Match
from .theme import colors

# Layouts and layout rules


layout_conf = {
    "border_focus": colors["focus"][0],
    "border_normal": colors["grey"][0],
    "border_width": 2,
    "margin": 8,
}

layouts = [
    MonadTall(**layout_conf),
    Max(),
    MonadWide(**layout_conf),
    Bsp(**layout_conf),
    Matrix(columns=2, **layout_conf),
    RatioTile(**layout_conf),
    Columns(),
    Tile(),
    TreeTab(),
    VerticalTile(),
    Zoomy(),
]

floating_layout = Floating(
    float_rules=[
        *Floating.default_float_rules,
        Match(wm_class="confirmreset"),  # gitk
        Match(wm_class="makebranch"),    # gitk
        Match(wm_class="maketag"),       # gitk
        Match(wm_class="ssh-askpass"),   # ssh-askpass
        Match(title="branchdialog"),     # gitk
        Match(title="pinentry"),         # GPG entry
        Match(wm_class='confirm'),
        Match(wm_class='dialog'),
        Match(wm_class='download'),
        Match(wm_class='error'),
        Match(wm_class='file_progress'),
        Match(wm_class='notification'),
        Match(wm_class='splash'),
        Match(wm_class='toolbar'),
    ],
    border_focus=colors["color4"][0],
)
