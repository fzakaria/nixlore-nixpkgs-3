From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia:Bump to 358.16
Date: Mon, 11 Jan 2016 13:03:53 +0000
Message-ID: <12272.c170542571@nixpkgs.nixlore.dev>
In-Reply-To: <12272@nixpkgs.nixlore.dev>
References: <12272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12272#issuecomment-170542571
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the latest stable release on master. The policy is written next to the version number: https://github.com/NixOS/nixpkgs/pull/12272/files#diff-2c0afda9e67d88b1f4975ee0f57c38deL17

For our stable branches it's probably better to keep the same branch (long-lived one) to reduce the likelihood of breakage, though I didn't comment on that in the expressions (yet). The relevant discussion was here: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-68009359

At this time we should also kill `nvidia_x11_beta` which is at 349.12 (probably make alias to our latest one ATM).
