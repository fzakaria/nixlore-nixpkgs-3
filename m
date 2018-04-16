From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build broken on master and 18.03
Date: Mon, 16 Apr 2018 14:36:12 +0000
Message-ID: <39001.c381621254@nixpkgs.nixlore.dev>
In-Reply-To: <39001@nixpkgs.nixlore.dev>
References: <39001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39001#issuecomment-381621254
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not offer a fix, but a temporarily workaround: Reverting 8667719f3040b645067a20d9027ebca6977339fb apparently fixed this for me.
