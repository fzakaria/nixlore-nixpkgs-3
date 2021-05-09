From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Sun, 09 May 2021 02:50:09 +0000
Message-ID: <74736.c835643766@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-835643766
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded from `linuxPackages_5_4` (20.09's `linuxPackages_latest`) to `linuxPackages_5_11` (`unstable's `linuxPackages_latest`) and also got this error. There may be some issue with X11 on some hardward and/or configurations  resulting in X11 having issues with some non-5.4 kernels?
