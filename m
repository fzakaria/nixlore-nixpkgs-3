From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 09:29:22 +0000
Message-ID: <25838.c302037008@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302037008
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  yes, it does. Once I adjust `.config/gtk-3.0/settings.ini` and `.gtkrc-2.0` to use Emacs key theme I get them working in both gtk+2 and gtk+3 apps.
