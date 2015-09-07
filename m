From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add playonlinux derivation.
Date: Mon, 07 Sep 2015 22:06:26 +0000
Message-ID: <9708.c138384191@nixpkgs.nixlore.dev>
In-Reply-To: <9708@nixpkgs.nixlore.dev>
References: <9708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9708#issuecomment-138384191
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm interested about playonlinux too!

I think you need to enable 32 bit opengl libraries as explained in the [wiki page about steam](https://nixos.org/wiki/Steam): just try putting `hardware.opengl.driSupport32Bit = true` in your configuration. I'll try too with your derivation if I have the time
