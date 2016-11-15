From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required NixOS packages to build wine from source
Date: Tue, 15 Nov 2016 08:39:10 +0000
Message-ID: <20283.c260580210@nixpkgs.nixlore.dev>
In-Reply-To: <20283@nixpkgs.nixlore.dev>
References: <20283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20283#issuecomment-260580210
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikael-andersson: you want to use `myWine`, e.g. `systemPackages = [ pkgs.myWine ];`

You should get an evaluation error immediately due to not specifying any hash for the download ;-)
