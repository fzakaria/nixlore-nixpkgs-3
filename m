From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skytemple: Make it compatible with pillow 13.0.0
Date: Tue, 15 Dec 2026 17:52:30 +0000
Message-ID: <590094.c7744480704@nixpkgs.nixlore.dev>
In-Reply-To: <590094@nixpkgs.nixlore.dev>
References: <590094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590094#issuecomment-7744480704
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215175230.K-8BLKkNTKxkbpAg2zginJ__fJ2y8WQnBlyO2WMWNP0@z>

> your upstream PR [SkyTemple/skytemple#854](https://github.com/SkyTemple/skytemple/pull/854) is failing their checks and is still in draft. I don't think this PR should be marked as ready until at least their CI passes. Further, once the code quality issues are addressed, you should include these patch files directly since they're from your fork.

Hi.

CI fail due to CI having issue. I’ll try to fix that, but that will need adding (official) support for python 3.14, needing a new release of skytemple-rust before hand. I’ll try to work on that, but that’s irrelevant to nixpkgs.

My changes worked fine, I tested the relevant part. (it also does actually work fine on python 3.14 if well configured. Which it is in Nixpkgs).

That being said, I included the patch in the PR directly.
