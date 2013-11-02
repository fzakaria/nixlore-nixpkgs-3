From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Sat, 02 Nov 2013 11:17:08 +0000
Message-ID: <1157.c27619953@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27619953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this error occur with GHC only? There should be plenty of builds in Nixpkgs that use the `-rpath` flag, so I guess all those builds would have to run into this issue, right?
