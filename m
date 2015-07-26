From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pidgin: better plugin support
Date: Sun, 26 Jul 2015 11:50:21 +0000
Message-ID: <8999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently some things are searched on a wrong place. Noticed by @akaWolf.
`gtkutils: gdk_pixbuf_new_from_file() returned nothing for file /nix/store/fcj5mra7lqh2qd3wmcfkwhwq8iihfv6a-pidgin-2.10.11/share/pixmaps/pidgin/protocols/16/vkontakte.png: Failed to open file '/nix/store/fcj5mra7lqh2qd3wmcfkwhwq8iihfv6a-pidgin-2.10.11/share/pixmaps/pidgin/protocols/16/vkontakte.png': No such file or directory`

Most likely, our patch for setting plugin search path will need to get improved.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8999
