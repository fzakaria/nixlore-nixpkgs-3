From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.macpack: init at 1.0.3
Date: Wed, 18 Apr 2018 07:26:40 +0000
Message-ID: <38807.c382290508@nixpkgs.nixlore.dev>
In-Reply-To: <38807@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807#issuecomment-382290508
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that this isn't a library, i.e. it shouldn't be imported using import macpack. Therfore, it should use buildPythonApplication and be moved out of pythonPackages.

Yes, that's a good point. Anyway, I realized that the way this utility distinguishes system libraries from user-installed ones seems fundamentally incompatible with a Nix-based layout. So I'm going to close this PR. Sorry for the noise.
