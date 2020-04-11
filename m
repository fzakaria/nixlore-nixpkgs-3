From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1: check secret paths before copying
Date: Sat, 11 Apr 2020 15:46:08 +0000
Message-ID: <85004.c612450545@nixpkgs.nixlore.dev>
In-Reply-To: <85004@nixpkgs.nixlore.dev>
References: <85004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85004#issuecomment-612450545
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically the assertion message is a little inaccurate; `"${someDerivation}/..."` is valid too. But I couldn't think of a better way to word it and that's pretty marginal.
