From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: init at 2.1.1
Date: Tue, 03 Sep 2019 19:26:39 +0000
Message-ID: <68019.r283211290@nixpkgs.nixlore.dev>
In-Reply-To: <68019@nixpkgs.nixlore.dev>
References: <68019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68019#pullrequestreview-283211290
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Import from derivation is not allowed in nixpkgs, so it's not possible to reuse an external nix expression like this. :)
