From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Fri, 09 Aug 2019 17:41:47 +0000
Message-ID: <56267.c520004738@nixpkgs.nixlore.dev>
In-Reply-To: <56267@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#issuecomment-520004738
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "work". That's a different package with different functionality.

The package I'm using is on CPAN. It's here: https://metacpan.org/pod/Net::Server::SS::PreFork

As I commented in my commit adding the package (which I should have pasted here):

> This package hasn't seen a release in about 9 years, and there are
> important features on master (namely, Unix socket support), so we'll
> get our version from Github.
