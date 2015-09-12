From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `virtualisation.docker.storageDriver' is used but not defined.
Date: Sat, 12 Sep 2015 13:31:41 +0000
Message-ID: <9801.c139769689@nixpkgs.nixlore.dev>
In-Reply-To: <9801@nixpkgs.nixlore.dev>
References: <9801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9801#issuecomment-139769689
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read the upstream documentation: https://docs.docker.com/reference/commandline/daemon/ (search for "Daemon storage-driver option"). At first the "overlay" option seemed like a good default, but they don't recommend it in production (see above link).
