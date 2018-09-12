From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git2r: add SSH support
Date: Wed, 12 Sep 2018 13:38:27 +0000
Message-ID: <46547.c420651270@nixpkgs.nixlore.dev>
In-Reply-To: <46547@nixpkgs.nixlore.dev>
References: <46547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46547#issuecomment-420651270
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is weird that packages that are commonly found in `buildInputs` are in `packagesWithNativeBuildInputs` and packages that are in `nativeBuildInputs` goes to `packagesWithBuildInputs`. cc @knedlsepp @peti 
@mnacamura Was this mixed up for R or is there a simple explanation?
