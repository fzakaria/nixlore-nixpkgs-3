From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Tue, 31 Jan 2017 23:36:26 +0000
Message-ID: <21875.c276528830@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-276528830
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`functo` and `typeMerge` are used when we have multiple option declarations which are declaring the same option with potentially different types.  This feature was already present for merging options which have submodules, and got generalized recently for solving the desktop/display manager issue by merging enumerated types.
