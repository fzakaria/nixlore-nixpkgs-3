From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fly: 6.0.0 -> 6.1.0
Date: Fri, 15 May 2020 12:33:22 +0000
Message-ID: <87885.r412602172@nixpkgs.nixlore.dev>
In-Reply-To: <87885@nixpkgs.nixlore.dev>
References: <87885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87885#pullrequestreview-412602172
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package build on x86_64, NixOS **fails**
- [ ] executables tested on x86_64, NixOS **fails**
- [ ] all depending packages build

##### Possible improvements

##### Comments

As commented in the code the `vendorSha256` hash is all zeros, which has to be changed to the actual hash of the vendored dependencies.
