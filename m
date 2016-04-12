From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.36.1 -> 0.38.0
Date: Tue, 12 Apr 2016 00:58:29 +0000
Message-ID: <14587.c208650734@nixpkgs.nixlore.dev>
In-Reply-To: <14587@nixpkgs.nixlore.dev>
References: <14587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14587#issuecomment-208650734
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also (not directly related to this PR): for a package to be built on Hydra `meta.platforms` has to be defined. I've done this in https://github.com/NixOS/nixpkgs/commit/d2dba02a87326c312884ac2095d7621932ff3e9f.
