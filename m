From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sile: Init at 0.9.4
Date: Tue, 07 Feb 2017 22:09:29 +0000
Message-ID: <22525.c278157954@nixpkgs.nixlore.dev>
In-Reply-To: <22525@nixpkgs.nixlore.dev>
References: <22525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22525#issuecomment-278157954
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied @vbgl patch for darwin compatibility.
I also switched back to current release 0.9.4. I therefore used `fetchurl` instead of `fetchgit` as it seemed easier and (guessing here) faster.
`bootstrap.sh` is not needed anymore. I don't know if it changes anything for darwin build. 
 
Thanks @vbgl and @rycee for your advices and explanations.
