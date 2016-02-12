From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Fri, 12 Feb 2016 19:20:19 +0000
Message-ID: <12203.c183456161@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-183456161
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What _is_ the size of the build? If it's too large to economically put on SSD, a hybrid filesystem (e.g. ZFS w/SLOG and L2ARC) gets you much higher performance than a HDD on its own.

But I have a four-core machine with dual SSDs sitting mostly idle. I'd like to try running a build on that, and a hybrid server for comparison, if there are any idiot-proof instructions anywhere.

It'd also be great if you could run Prometheus' node_exporter on the Hydra machine. I'd be happy to help set that up, if you want; doesn't need root access. (Or I could talk you through it on IRC.)
