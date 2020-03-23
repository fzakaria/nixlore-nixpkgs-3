From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildGoModule: enable strictDeps
Date: Mon, 23 Mar 2020 05:00:34 +0000
Message-ID: <82787.c602386326@nixpkgs.nixlore.dev>
In-Reply-To: <82787@nixpkgs.nixlore.dev>
References: <82787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82787#issuecomment-602386326
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few macOS things broke from this:

https://hydra.nixos.org/eval/1576403#tabs-now-fail

I'm not actually sure why, but it looks like they are all missing Security framework.
