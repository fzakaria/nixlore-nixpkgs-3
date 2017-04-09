From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Octave HG version, use with purePackages.octave
Date: Sun, 09 Apr 2017 13:08:09 +0000
Message-ID: <24520.c292784833@nixpkgs.nixlore.dev>
In-Reply-To: <24520@nixpkgs.nixlore.dev>
References: <24520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24520#issuecomment-292784833
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @7c6f434c, so I've modified the PR now adding a patch to Octave that creates an explicit runtime dep on texinfo.  I also made a couple of changes to the octaveHg package: some reformatting, and also moved the bootstrap to `prePatch` instead of `preConfigure`.  Retested with `nox-review`
