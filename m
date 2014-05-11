From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins test fails
Date: Sun, 11 May 2014 19:48:07 +0000
Message-ID: <2308.c42780920@nixpkgs.nixlore.dev>
In-Reply-To: <2308@nixpkgs.nixlore.dev>
References: <2308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2308#issuecomment-42780920
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm. Looked into the logs. The test fails but the nix-build for the test does not exit with status 0. The command I'm using is:

`nix-build --no-out-link release.nix -A tests.jenkins.x86_64-linux`

Is this command expect to return status 0 when the test fails?
