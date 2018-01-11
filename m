From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Remove dynamiccompile tests for Darwin too
Date: Thu, 11 Jan 2018 20:32:05 +0000
Message-ID: <33723.c357052371@nixpkgs.nixlore.dev>
In-Reply-To: <33723@nixpkgs.nixlore.dev>
References: <33723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33723#issuecomment-357052371
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question remains why it is not building on hydra for Linux. https://hydra.nixos.org/job/nixpkgs/trunk/ldc.x86_64-linux

I built it on my NixOS machine with sandboxing for the PR and just before again to test against current master but both builds were successful. The bot build was also successful but hydra failed two times. Very strange.
Has someone an idea?
