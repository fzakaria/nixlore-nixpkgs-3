From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [security] matrix-synapse: 1.1.0 -> 1.2.1
Date: Sat, 27 Jul 2019 11:10:09 +0000
Message-ID: <65463.c515676071@nixpkgs.nixlore.dev>
In-Reply-To: <65463@nixpkgs.nixlore.dev>
References: <65463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65463#issuecomment-515676071
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting this security update to `release-19.03` would require a more recent version of `pythonPackages.service-identity` (18.1.0 instead of 17.0.0 currently in 19.03).

~~I'm not sure whether we should update that package globally or use a different version locally for the backport.~~

Backport: https://github.com/NixOS/nixpkgs/pull/65464
