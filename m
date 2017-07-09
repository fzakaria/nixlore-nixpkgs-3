From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install intellij even though it's present in nixpkgs
Date: Sun, 09 Jul 2017 17:05:45 +0000
Message-ID: <27234.c313932245@nixpkgs.nixlore.dev>
In-Reply-To: <27234@nixpkgs.nixlore.dev>
References: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234#issuecomment-313932245
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh... my mistake. I had tried `nix-env -qa '*idea*'` instead of `nix-env -qa '.*idea.*'` I guess I'm just too used to bash.

Thanks for your assistance! =)
