From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcm: Use Nix store path for RCM_LIB
Date: Sun, 25 Jan 2015 20:31:28 +0000
Message-ID: <5959.c71391624@nixpkgs.nixlore.dev>
In-Reply-To: <5959@nixpkgs.nixlore.dev>
References: <5959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5959#issuecomment-71391624
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You introduced the attributes of the derivation using `rec` but you're not reusing any of it attrs anywhere.
