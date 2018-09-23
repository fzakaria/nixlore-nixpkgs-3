From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 21:47:38 +0000
Message-ID: <47202.c423850419@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423850419
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the log looks like the build process suddenly died for whatever reason. Could be a transient problem on the specific build machine. Let's observe some more builds on Hydra and see what happens...
