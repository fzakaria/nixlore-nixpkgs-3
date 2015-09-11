From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: init at 5.5.2
Date: Fri, 11 Sep 2015 18:54:38 +0000
Message-ID: <9499.c139628099@nixpkgs.nixlore.dev>
In-Reply-To: <9499@nixpkgs.nixlore.dev>
References: <9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9499#issuecomment-139628099
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite Scilab running okay for everything I've needed and even doing
things like running TCL without having it being told Nix's version is,
ldd says that there are a bunch of bundled .so's with dependencies not
found (things that aren't on buildInputs, lapack etc.).  I'll patch
these too.  <WIP>
