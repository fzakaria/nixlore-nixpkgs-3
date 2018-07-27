From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch shebang for macOS
Date: Fri, 27 Jul 2018 10:04:01 +0000
Message-ID: <44147.c408373751@nixpkgs.nixlore.dev>
In-Reply-To: <44147@nixpkgs.nixlore.dev>
References: <44147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44147#issuecomment-408373751
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I cannot debug this further without macOS. The script that is used to build this does not open a shell so the error message does not make sense to me: https://github.com/mpv-player/mpv/blob/master/wscript_build.py#L55

https://github.com/mpv-player/mpv/blob/master/TOOLS/file2string.py
