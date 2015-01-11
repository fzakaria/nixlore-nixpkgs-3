From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'bower' utility is broken
Date: Sun, 11 Jan 2015 09:51:22 +0000
Message-ID: <5629.c69488891@nixpkgs.nixlore.dev>
In-Reply-To: <5629@nixpkgs.nixlore.dev>
References: <5629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5629#issuecomment-69488891
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, that's probably because nix detected same version and didn't update
package, despite builder being fixed for recursive dependencies.
On Jan 11, 2015 8:30 AM, "bburdette" notifications@github.com wrote:

> Closed #5629 https://github.com/NixOS/nixpkgs/issues/5629.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5629#event-217056299.
