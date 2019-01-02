From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile go project with cgo
Date: Wed, 02 Jan 2019 09:34:20 +0000
Message-ID: <52706.c450819097@nixpkgs.nixlore.dev>
In-Reply-To: <52706@nixpkgs.nixlore.dev>
References: <52706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52706#issuecomment-450819097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same file already exists, so I don' know why tries to recompile it. Usually this happens when build systems are injecting `-i` into go builds.
