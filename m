From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: enable on aarch64 and armv7
Date: Thu, 23 Aug 2018 18:11:06 +0000
Message-ID: <45312.c415515997@nixpkgs.nixlore.dev>
In-Reply-To: <45312@nixpkgs.nixlore.dev>
References: <45312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45312#issuecomment-415515997
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv.hostPlatform.isArm is a synonym for stdenv.hostPlatform.isAarch32, so it doesn't apply the patch on aarch64 and the build fails: https://hydra.nixos.org/build/80107778

As this has been merged, should I open a new pull request to fix it?
