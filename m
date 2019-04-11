From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport] spectral: 2018-09-24 -> 2019-03-03
Date: Thu, 11 Apr 2019 13:26:52 +0000
Message-ID: <58119.r225533088@nixpkgs.nixlore.dev>
In-Reply-To: <58119@nixpkgs.nixlore.dev>
References: <58119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58119#pullrequestreview-225533088
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Missed the darwin failure. This [is apparently already the case on master](https://hydra.nixos.org/job/nixpkgs/trunk/spectral.x86_64-darwin), so it should be sufficient to restrict the `platforms` to linux.
