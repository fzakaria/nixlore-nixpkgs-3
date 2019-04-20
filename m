From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-dock: init at 4.9.8
Date: Sat, 20 Apr 2019 11:25:44 +0000
Message-ID: <59244.c485097016@nixpkgs.nixlore.dev>
In-Reply-To: <59244@nixpkgs.nixlore.dev>
References: <59244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59244#issuecomment-485097016
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages also have similar plugins systems:
- `dde-polkit-agent` (in C++ and Qt):
I have a similar fix in a forthcoming PR
- `deepin-wm` (in Vala):
Although I do not know Vala, I have tried to write a similar fix in a forthcoming PR. The plugins dir can be set at compilation time.
- `deepin-mutter` (in C and glib):
I have a similar fix in a forthcoming PR. The plugins dir can be set at compilation time.

For `deepin-wm` and `deepin-mutter` approach 1 may be easier.
