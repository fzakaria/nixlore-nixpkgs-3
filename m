From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS python tests intermittently fail with Fatal Python error
Date: Fri, 08 May 2020 05:39:29 +0000
Message-ID: <86889.c625641004@nixpkgs.nixlore.dev>
In-Reply-To: <86889@nixpkgs.nixlore.dev>
References: <86889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86889#issuecomment-625641004
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some general explanation regarding this issue
https://stackoverflow.com/questions/45267439/fatal-python-error-and-bufferedwriter

https://github.com/NixOS/nixpkgs/blob/236fdbcb62678a0db6850d5e15805935be622080/nixos/lib/test-driver/test-driver.py#L751
