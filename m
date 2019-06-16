From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Sun, 16 Jun 2019 18:07:23 +0000
Message-ID: <56267.c502473394@nixpkgs.nixlore.dev>
In-Reply-To: <56267@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#issuecomment-502473394
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is depended on by Hydra; adding this dependency makes it possible to use this functionality of Starman with Hydra, which was previously broken.

Pinging @volth for review of Perl, @grahamc and @edolstra for relevance to Hydra
