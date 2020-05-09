From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 09 May 2020 18:00:47 +0000
Message-ID: <75827.c626213692@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-626213692
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytorchWithCuda` is broken on `master`; help requested, but since it's not a regression relative to this PR, and since this PR has significant improvements to `pytorch`, I propose merging as-is and fixing cuda in another PR.

`ignite` required an upgrade to keep it building.

@GrahamcOfBorg eval
