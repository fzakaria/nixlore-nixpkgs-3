From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Tue, 19 Feb 2019 21:35:52 +0000
Message-ID: <56037.c465320167@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-465320167
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already https://github.com/NixOS/nixpkgs/pull/49802 but it was never completed.

I think the main issue why it was done as a seprate service there is that there is no migration path from prometheus 1 to 2.
