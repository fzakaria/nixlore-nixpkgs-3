From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: install missing libraries for nvprof
Date: Sat, 12 Sep 2020 06:33:04 +0000
Message-ID: <83291.r487208762@nixpkgs.nixlore.dev>
In-Reply-To: <83291@nixpkgs.nixlore.dev>
References: <83291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83291#pullrequestreview-487208762
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Added an upper bound, since this doesn't work with `cudatoolkit` 11 (which already works correctly).

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
