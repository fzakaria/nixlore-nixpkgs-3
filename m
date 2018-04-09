From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google compute image build generating empty tarball on btrfs root fs
Date: Mon, 09 Apr 2018 09:12:08 +0000
Message-ID: <38608.c379686810@nixpkgs.nixlore.dev>
In-Reply-To: <38608@nixpkgs.nixlore.dev>
References: <38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38608#issuecomment-379686810
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around the issue by using a nixops vm to do the build, strongly suspect btrfs is incompatible with buildvm .
