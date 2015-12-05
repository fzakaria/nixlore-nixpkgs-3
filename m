From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ums: init at 5.3.1
Date: Sat, 05 Dec 2015 19:33:41 +0000
Message-ID: <11485.c162239997@nixpkgs.nixlore.dev>
In-Reply-To: <11485@nixpkgs.nixlore.dev>
References: <11485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11485#issuecomment-162239997
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thall tnx!
@spwhitt i've merged this PR even if it builds from prepackaged tarball. other distros are also building it this way (eg. Arch -> https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ums) and if we look at the recommended way how to build it from source you will see there is some netbeans ide clicking required (https://github.com/UniversalMediaServer/UniversalMediaServer/wiki/How-to-Build-UMS-%28Advanced%29). while it would be preferred to have it build from source, it would make little sense to raise the bar even higher then other distros.
