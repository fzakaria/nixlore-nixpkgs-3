From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11 - apply only patches for the right kernel
Date: Sat, 10 Aug 2019 18:04:09 +0000
Message-ID: <66421.c520168700@nixpkgs.nixlore.dev>
In-Reply-To: <66421@nixpkgs.nixlore.dev>
References: <66421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66421#issuecomment-520168700
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would only fix the issue for `4.19` while it would still fail on `5.x` since the patch is still being applied. If the patch is still needed on `5.2` editing the patch so that it applies cleanly would be the solution but if it isn't needed just drop it.
