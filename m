From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jupyter: Fix documentation example for `jupyter.kernels`
Date: Sun, 03 Mar 2019 08:22:01 +0000
Message-ID: <56415.r209899300@nixpkgs.nixlore.dev>
In-Reply-To: <56415@nixpkgs.nixlore.dev>
References: <56415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56415#pullrequestreview-209899300
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The variables need to be escaped correctly. This is an example, so we don't want it to actually evaluate them.
