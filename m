From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Tue, 15 Jan 2019 22:13:57 +0000
Message-ID: <47302.c454572216@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-454572216
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, on mac just calling it from cli explicitly works:
`
/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl -I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl -I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl -I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl -I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl -I/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/lib/perl5/site_perl -I/nix/store/3fkxk27px7ajvf6akrfna3kmsnf34hv7-perl5.28.0-File-Next-1.16/lib/perl5/site_perl -I/nix/store/93i93v14dsmvvb1p06ny9sdwirhz4gca-perl5.28.0-ack-2.24/lib/perl5/site_perl /nix/store/93i93v14dsmvvb1p06ny9sdwirhz4gca-perl5.28.0-ack-2.24/bin/ack --help
`
