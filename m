From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Thu, 20 Nov 2014 21:11:04 +0000
Message-ID: <5058.c63880356@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-63880356
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I called it `networking.envVarsProxy` because it complained about already defined `networking.proxy` otherwise... (with networking.proxy.envVars, the prefix is the same and it seems to be problematic)
