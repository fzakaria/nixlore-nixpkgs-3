From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS zsh configuration clobbers $PATH in /etc/profile by default
Date: Thu, 31 May 2018 16:56:07 +0000
Message-ID: <41290.c393600361@nixpkgs.nixlore.dev>
In-Reply-To: <41290@nixpkgs.nixlore.dev>
References: <41290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41290#issuecomment-393600361
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra .zshenv will run BEFORE /etc/profile, actually, and according to the zsh manual, this is where user path should be configured.
