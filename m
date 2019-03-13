From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: 20180220 -> 20190310
Date: Wed, 13 Mar 2019 14:55:27 +0000
Message-ID: <57582.c472457102@nixpkgs.nixlore.dev>
In-Reply-To: <57582@nixpkgs.nixlore.dev>
References: <57582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57582#issuecomment-472457102
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this doesn't fail on hydra, is that the bug is only related to the EFI targets of ipxe. We could change the pkg to build everything, which would cause longer build times, but also catch potential errors like these in the future.

Despite not actually failing, it's probably still related to #56826 :P
