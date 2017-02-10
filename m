From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 21
Date: Fri, 10 Feb 2017 00:07:36 +0000
Message-ID: <22549.c278817767@nixpkgs.nixlore.dev>
In-Reply-To: <22549@nixpkgs.nixlore.dev>
References: <22549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22549#issuecomment-278817767
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems unlikely that removing xwidgets would break emacs on darwin. xwidgets is for embedding other windows inside emacs, surely darwin emacs does not *rely* on that to function?
