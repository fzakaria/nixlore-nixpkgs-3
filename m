From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Fri, 25 Mar 2022 09:06:22 +0000
Message-ID: <42117.c1078803860@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-1078803860
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite annoying, it's not explained anywhere that `unshare` basically doesn't work on NixOS due to these wrappers. At least this should be documented somewhere and the fix is: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-974194691
