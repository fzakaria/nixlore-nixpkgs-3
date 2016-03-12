From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy fails to build on newer CPUs (due to current openblas 0.2.14 dependency)
Date: Sat, 12 Mar 2016 17:21:59 +0000
Message-ID: <13163.c195777046@nixpkgs.nixlore.dev>
In-Reply-To: <13163@nixpkgs.nixlore.dev>
References: <13163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13163#issuecomment-195777046
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now testing the RC.
@bjornfor , do you know whether `nix.useChroot = true;` would hide processor information?
