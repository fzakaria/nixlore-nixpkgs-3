From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: API_ID_PUBLISHED_FLOOD at Telegram Desktop (api_id override?)
Date: Sun, 10 Feb 2019 19:58:42 +0000
Message-ID: <55271.c462166610@nixpkgs.nixlore.dev>
In-Reply-To: <55271@nixpkgs.nixlore.dev>
References: <55271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55271#issuecomment-462166610
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to find a solution that works well for NixOS and other Linux distributions in general.

What other distributions do (the default API ID ist the rate limited one):
- [Arch](https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop#n84): Default API ID
- [Alpine](https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD#n86): Default API ID
- [FreeBSD Ports](https://svnweb.freebsd.org/ports/head/net-im/telegram-desktop/Makefile?revision=492232&view=markup#l45): Default API ID
- [Debian](https://salsa.debian.org/debian/telegram-desktop/commit/fc149cad60ffdd5475290520f29b02fdcebc2480#8756c63497c8dc39f7773438edf53b220c773f67_24_25): Custom API ID
- [openSUSE](https://build.opensuse.org/package/view_file/openSUSE:Factory/telegram-desktop/telegram-desktop.spec?expand=1): Custom API ID
- [Void Linux](https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template#L42): Custom API ID
- [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/net-im/telegram-desktop-bin/telegram-desktop-bin-1.5.12.ebuild?id=732bb4a9be58c8d5f7249c5be0baba8cd66c36f6): Binary package -> upstream API ID
- [Snap](https://github.com/telegramdesktop/tdesktop/blob/8fab9167beb2407c1153930ed03a4badd0c2b59f/snap/snapcraft.yaml#L87-L88): Custom API ID
- [Flatpak](https://github.com/flathub/org.telegram.desktop/blob/06964246f7a7678a421753b6639523ddb5ef650f/org.telegram.desktop.json#L161-L162): Custom API ID

API ID list:
- Upstream API ID: 2040
- Default API ID: 17349
- Debian: 50322
- Void Linux: 209235
- openSUSE: 340630
- Snap/Flatpak: 611335

Contacting Telegram:
- [x] https://twitter.com/smstelegram (https://telegram.org/faq#smstelegram-login-help-on-twitter)
  - 2x via DM, no response
- [x] https://telegram.org/support
  - 2x, no response
- [x] Telegram Desktop -> Settings -> Ask a Question
  - By volunteers (-> cannot provide an official answer)
- [x] Markus Ra (+42 in Telegram, https://telegram.org/press#press-contacts)
  - ~~WIP, might know someone~~ No response / read receipt
- [ ] https://twitter.com/telegram
