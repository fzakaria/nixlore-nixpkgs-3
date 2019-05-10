From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dejavu-fonts failing to build when cross-compiling
Date: Fri, 10 May 2019 08:10:58 +0000
Message-ID: <61212.c491200400@nixpkgs.nixlore.dev>
In-Reply-To: <61212@nixpkgs.nixlore.dev>
References: <61212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61212#issuecomment-491200400
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 2. is pretty trivial to implement (just add the string `nixpkgs-update: no auto update` tot the derivation), so we could do that until we find a new solution.

@ryantm, is @r-ryantm capable of running post-update scripts?
