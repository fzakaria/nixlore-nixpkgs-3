From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: No need to hack around broken patchShebangs anymore
Date: Tue, 11 Sep 2018 20:28:42 +0000
Message-ID: <46542.c420414216@nixpkgs.nixlore.dev>
In-Reply-To: <46542@nixpkgs.nixlore.dev>
References: <46542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46542#issuecomment-420414216
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if runtimeShellPackage should be automatically in build inputs? This could lead to less surprises as it has historically just *worked* when not cross compiling.
