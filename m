From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Thu, 20 Oct 2016 11:26:17 +0000
Message-ID: <19698.c255079836@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255079836
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build succeeds on 16.09 (https://hydra.nixos.org/build/42376325) and unstable (https://hydra.nixos.org/build/41905516), but the tests only fail on the latter branch, giving the same error as in the OP.  As far as grsec is concerned, the 16.09 branch should be equivalent to master. How vexing ...
