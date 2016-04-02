From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Sat, 02 Apr 2016 22:03:55 +0000
Message-ID: <14392.c204809592@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-204809592
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's just a matter of building the various kernel packages, perhaps testing in a virtual machine, see that it doesn't break any of the tests under `nixos/tests`.

I wonder, to what extent does this interfere with legitimate ptracing? Perhaps the most severe ptrace restrictions ought to be disabled out-of-the box.
