From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recode-3.7-git
Date: Wed, 06 Mar 2013 08:01:33 +0000
Message-ID: <354.c14487099@nixpkgs.nixlore.dev>
In-Reply-To: <354@nixpkgs.nixlore.dev>
References: <354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354#issuecomment-14487099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you remove doCheck?

BTW, after merging we may have to add libiconv for some non-linux platforms.

I also had to do some tweaks for 3.6 for stdenv-updates as there was a problem with new automake. https://github.com/NixOS/nixpkgs/commit/f20ff74afe62857376f1e3a081944500cca4e3ce This may fix it or it may not :-) We'll probably see after merging.
