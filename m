From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: 0.1.9 -> 0.1.10
Date: Fri, 10 May 2019 15:22:37 +0000
Message-ID: <61216.c491327863@nixpkgs.nixlore.dev>
In-Reply-To: <61216@nixpkgs.nixlore.dev>
References: <61216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61216#issuecomment-491327863
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally too and it works as intended.
It's missing some icons in the toolbar though, and it logs warnings
```ini
(arandr:32601): Gtk-WARNING **: 17:16:25.179: Error loading theme icon 'document-new' for stock: Icon 'document-new' not present in theme Adwaita
(arandr:32601): Gtk-WARNING **: 17:16:25.180: Error loading theme icon 'document-open' for stock: Icon 'document-open' not present in theme Adwaita
(arandr:32601): Gtk-WARNING **: 17:16:25.180: Error loading theme icon 'document-save-as' for stock: Icon 'document-save-as' not present in theme Adwaita
```
