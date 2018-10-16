From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Tue, 16 Oct 2018 23:11:16 +0000
Message-ID: <48596.c430432956@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430432956
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This installs two separate executables in `bin/`: `speedtest` and `speedtest-cli`, both with wrappers. Both seem to produce the same result. Is there supposed to be a difference? Or is one of them redundant?
