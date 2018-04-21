From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Sat, 21 Apr 2018 07:59:07 +0000
Message-ID: <39117.c383276146@nixpkgs.nixlore.dev>
In-Reply-To: <39117@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#issuecomment-383276146
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I recall, upstream also recommends fetching a tarball from their site instead of pulling from github so you'll probably want to change ```fetchFromGitHub``` to ```fetchurl```.
