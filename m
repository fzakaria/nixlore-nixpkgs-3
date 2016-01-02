From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice Spreadsheet crashes while try to set border to cell(s)
Date: Sat, 02 Jan 2016 19:37:34 +0000
Message-ID: <12069.c168422167@nixpkgs.nixlore.dev>
In-Reply-To: <12069@nixpkgs.nixlore.dev>
References: <12069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12069#issuecomment-168422167
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, your mentioning toolbars reminded me that I have a relatively narrow LibreOffice window by default and don't see the entire toolbar. 

Reproduced the crash by using the toolbar button (previously I only tried borders via cell formatting)

`scalc --backtrace` seems to give a nice backtrace via `gdb`. Will try to understand whether it is a unique problem now…
