From: "Dil3mm4" <Dil3mm4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JDK issues
Date: Fri, 06 Dec 2019 23:04:58 +0000
Message-ID: <75055.c562773781@nixpkgs.nixlore.dev>
In-Reply-To: <75055@nixpkgs.nixlore.dev>
References: <75055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75055#issuecomment-562773781
X-GitHub-Login: Dil3mm4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah got it fixed adding fontconfig, and freetype, didn't even get the mail and spent 3 more hrs on it, damn. 

Anyway it seems that over other linux distros as Debian and friends, jdk ships freetype and co. pkgs as dependency (or bundled, didn't really double check), therefore on those envs the issues wasn't happening. 
And anyway I wasn't using AOSP's prebuilt. 

Will leave it opened waiting for someone with a higher knowledge than mine to determinate if it's an issue imputable to jdk nixos pkgs itself or not. 

For the time being, thanks.
