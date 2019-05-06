From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt 5.12.0 -> 5.12.3 WIP
Date: Mon, 06 May 2019 21:48:43 +0000
Message-ID: <60119.c489795952@nixpkgs.nixlore.dev>
In-Reply-To: <60119@nixpkgs.nixlore.dev>
References: <60119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60119#issuecomment-489795952
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running my desktop now with Qt 5.12.3 (this patch) and the latest KDE software on NixOS 19.03.

Everything works except the global KWin shortcuts (Alt-Tab, Ctrl-F1 etc). Other global shortcut like Alt-Space / Alt-F2, Meta-P still work. I'm not sure this is related to this patch.
