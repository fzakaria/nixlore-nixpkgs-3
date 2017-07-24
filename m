From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Mon, 24 Jul 2017 08:22:08 +0000
Message-ID: <27574.c317352521@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-317352521
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for tracking this down. It's a bit sad that http://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ecryptfs.x86_64-linux isn't failing, is there something we could add to it to capture this failure?
