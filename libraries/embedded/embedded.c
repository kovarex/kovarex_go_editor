// The files of resources/ the editor carries in its executable, by C23's #embed.
#include "embedded.h"

const unsigned char GUI_ATLAS_PNG[] = {
#embed "../../resources/gui.png"
};
const size_t GUI_ATLAS_PNG_SIZE = sizeof(GUI_ATLAS_PNG);

const unsigned char FONT_REGULAR_TTF[] = {
#embed "../../resources/fonts/TitilliumWeb-Regular.ttf"
};
const size_t FONT_REGULAR_TTF_SIZE = sizeof(FONT_REGULAR_TTF);

const unsigned char FONT_SEMIBOLD_TTF[] = {
#embed "../../resources/fonts/TitilliumWeb-SemiBold.ttf"
};
const size_t FONT_SEMIBOLD_TTF_SIZE = sizeof(FONT_SEMIBOLD_TTF);

const unsigned char FONT_BOLD_TTF[] = {
#embed "../../resources/fonts/TitilliumWeb-Bold.ttf"
};
const size_t FONT_BOLD_TTF_SIZE = sizeof(FONT_BOLD_TTF);

const unsigned char ICON_INFO_PNG[] = {
#embed "../../resources/icons/info-blue.png"
};
const size_t ICON_INFO_PNG_SIZE = sizeof(ICON_INFO_PNG);

const unsigned char ICON_RESET_PNG[] = {
#embed "../../resources/icons/reset.png"
};
const size_t ICON_RESET_PNG_SIZE = sizeof(ICON_RESET_PNG);

const unsigned char ICON_RESET_WHITE_PNG[] = {
#embed "../../resources/icons/reset-white.png"
};
const size_t ICON_RESET_WHITE_PNG_SIZE = sizeof(ICON_RESET_WHITE_PNG);

const unsigned char ICON_SEARCH_PNG[] = {
#embed "../../resources/icons/search-white.png"
};
const size_t ICON_SEARCH_PNG_SIZE = sizeof(ICON_SEARCH_PNG);

const unsigned char APP_ICON_PNG[] = {
#embed "../../resources/icon/goeditor-256.png"
};
const size_t APP_ICON_PNG_SIZE = sizeof(APP_ICON_PNG);

const unsigned char BOARD_WOOD_JPG[] = {
#embed "../../resources/wood/BoardWood.jpg"
};
const size_t BOARD_WOOD_JPG_SIZE = sizeof(BOARD_WOOD_JPG);
