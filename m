From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application no longer in PATH, worked previously though?
Date: Sun, 23 Dec 2018 19:42:19 +0000
Message-ID: <52731.c449659367@nixpkgs.nixlore.dev>
In-Reply-To: <52731@nixpkgs.nixlore.dev>
References: <52731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52731#issuecomment-449659367
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah the actual issue was I installed a package that  resulted in  `nixos-rebuild switch` failing, which in turn resulted in missing executable in the PATH somehow. Not sure if this is expected behavior? But none the less easy enough to resolve by removing the package I added and rebuilding.

Thanks for the notice about 18.03 - I'll look into this.
