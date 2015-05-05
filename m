From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn service waits a long time and fails
Date: Tue, 05 May 2015 14:21:38 +0000
Message-ID: <7703.c99092896@nixpkgs.nixlore.dev>
In-Reply-To: <7703@nixpkgs.nixlore.dev>
References: <7703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7703#issuecomment-99092896
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like related to this: https://bugs.launchpad.net/ubuntu/+source/openvpn/+bug/1374782

I believe this is critical for headless servers, asking for a password interactively. I'm currently overriding `Type=simple` in nixpkgs, because I'm unable to mkForce it from configuration.nix.
