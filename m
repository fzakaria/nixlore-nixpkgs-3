From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux packages on stable channels
Date: Thu, 15 Nov 2018 21:16:24 +0000
Message-ID: <50412.c439192950@nixpkgs.nixlore.dev>
In-Reply-To: <50412@nixpkgs.nixlore.dev>
References: <50412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50412#issuecomment-439192950
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal for EOL'd kernels are not an issue IMHO, it's more about how a removal without a new kernel version causes a downgrade. And furthermore, new kernels are a generally (imho) good thing. Additionally, users seem [generally surprised](https://www.reddit.com/r/NixOS/comments/9x8kdr/why_the_latest_kernel_is_not_updated_in_repo/) that `_latest` doesn't point to the latest stable released kernel.

So:

  * For current stable minus 1 (e.g. 18.03 right now) once it's past our EOL I have no strong opinions out of anything. Your additional updates can continue as they do, without adding new kernels. They already exceed the minimum efforts :+1:.
  * For current stable (e.g. 18.09 right now) backporting all kernel updates and additions as they are on unstable is probably for the best.

And finally, thanks!
