From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.1-1 -> 1.1.3-1
Date: Thu, 07 Mar 2019 10:41:45 +0000
Message-ID: <56926.r211710735@nixpkgs.nixlore.dev>
In-Reply-To: <56926@nixpkgs.nixlore.dev>
References: <56926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56926#pullrequestreview-211710735
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested and works, but could you add something like `ln -s $out/lib/protonmail-bridge $out/bin/Desktop-Bridge` for backwards compatibility?
