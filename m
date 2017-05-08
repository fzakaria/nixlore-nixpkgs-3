From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 19:36:48 +0000
Message-ID: <25620.c299968424@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-299968424
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like other apps like `wicd` also use (the equivalent of) `makeWrapper` on every single executable Python script: https://github.com/NixOS/nixpkgs/blob/66d3b9a02d78cddc7ac0623fda44ac5895cd5951/pkgs/tools/networking/wicd/default.nix#L33-L49
