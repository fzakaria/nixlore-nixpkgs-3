From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: add libappindicator-gtk3 for appindicator support
Date: Tue, 26 Jun 2018 15:37:04 +0000
Message-ID: <42184.c400355536@nixpkgs.nixlore.dev>
In-Reply-To: <42184@nixpkgs.nixlore.dev>
References: <42184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42184#issuecomment-400355536
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases `pasystray` closure size from 256M to 396M on my machine. Among others, `libappindicator-gtk3` pulls in `python2` , `cups`, `linux-headers`.
