From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Fri, 15 Jun 2018 20:01:04 +0000
Message-ID: <40706.c397727291@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-397727291
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same problem with qt59 on NixOS 18.03.

The problem could perhaps be fixed by patching `lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake` after install. I do not know what QICNSPlugin is for. Perhaps a workaround is to disable it.
