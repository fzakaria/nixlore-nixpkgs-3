From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD or related packages are broken on NixOS 18.09
Date: Tue, 15 May 2018 21:59:42 +0000
Message-ID: <40461.c389327120@nixpkgs.nixlore.dev>
In-Reply-To: <40461@nixpkgs.nixlore.dev>
References: <40461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40461#issuecomment-389327120
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it looks like `dmd`, which is a dependency of `tilix`, has been broken on `master` since April 11. 



> Is this somehow related to #40456?

No. This issue just means that the `nixos-unstable` channel has not advanced since a week ago.
