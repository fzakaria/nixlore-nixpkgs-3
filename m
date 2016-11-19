From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin packages get linked with two different copies of system framework, causing strange runtime errors
Date: Sat, 19 Nov 2016 13:00:35 +0000
Message-ID: <12346.c261712611@nixpkgs.nixlore.dev>
In-Reply-To: <12346@nixpkgs.nixlore.dev>
References: <12346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12346#issuecomment-261712611
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I just came across this issue, trying to use `python35Packages.watchdog` on darwin, which fails with a segmentation fault.
