From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.plotly: 3.3.0 -> 3.4.0
Date: Sun, 18 Nov 2018 22:45:28 +0000
Message-ID: <50605.c439732886@nixpkgs.nixlore.dev>
In-Reply-To: <50605@nixpkgs.nixlore.dev>
References: <50605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50605#issuecomment-439732886
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check phase for pandas should be disabled on aarch64. I often see failing numpy-style tests for aarch64 packages. I don't think upstream tests those architectures.
