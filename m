From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetPatricia and perlPackages.NetCIDRLite (new)
Date: Fri, 19 May 2017 18:13:04 +0000
Message-ID: <25908.c302773909@nixpkgs.nixlore.dev>
In-Reply-To: <25908@nixpkgs.nixlore.dev>
References: <25908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25908#issuecomment-302773909
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works OK for me:
```
rycee@beta:~/devel/nixpkgs$ nix-env -f . -iA perlPackages.NetPatricia
installing ‘perl-Net-Patricia-1.22’
rycee@beta:~/devel/nixpkgs$ find -L /home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/Net
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/Net/CIDR
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/Net/CIDR/Lite.pm
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/Net
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/Net/Patricia.pm
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net/Patricia
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net/Patricia/.packlist
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net/Patricia/Patricia.so
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net/CIDR
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net/CIDR/Lite
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Net/CIDR/Lite/.packlist
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Socket6
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Socket6/.packlist
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/auto/Socket6/Socket6.so
/home/rycee/.nix-profile/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi/Socket6.pm
```
