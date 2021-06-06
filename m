From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin: better plugin support
Date: Sun, 06 Jun 2021 00:49:23 +0000
Message-ID: <8999.c855317478@nixpkgs.nixlore.dev>
In-Reply-To: <8999@nixpkgs.nixlore.dev>
References: <8999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8999#issuecomment-855317478
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue with icons still there:

```
(02:32:28) gtkutils: gdk_pixbuf_new_from_file() returned nothing for file /nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/22/sipe.png: Failed to open file “/nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/22/sipe.png”: No such file or directory
(02:32:29) gtkutils: gdk_pixbuf_new_from_file() returned nothing for file /nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/16/sipe.png: Failed to open file “/nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/16/sipe.png”: No such file or directory
(02:32:29) gtkutils: gdk_pixbuf_new_from_file() returned nothing for file /nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/16/slack.png: Failed to open file “/nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/16/slack.png”: No such file or directory
(02:32:29) gtkutils: gdk_pixbuf_new_from_file() returned nothing for file /nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/16/telegram.png: Failed to open file “/nix/store/yf2rh51p477y9rhjjmynfmp5m6bhli66-pidgin-2.13.0/share/pixmaps/pidgin/protocols/16/telegram.png”: No such file or directory
```
