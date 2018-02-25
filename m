From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting from luks drive fails with latest kernel
Date: Sun, 25 Feb 2018 20:16:46 +0000
Message-ID: <30940.c368340786@nixpkgs.nixlore.dev>
In-Reply-To: <30940@nixpkgs.nixlore.dev>
References: <30940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30940#issuecomment-368340786
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fix is incomplete, as it does not help users which set their own cryptoModules.
