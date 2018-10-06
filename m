From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Sat, 06 Oct 2018 04:13:33 +0000
Message-ID: <47859.c427544352@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-427544352
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Haven't looked at the PR in details yet.*

Nextcloud *probably* goes into the security sensitive category for backports; it's often exposed to the whole wild web. Unless it gets an LTS version, or another distro has security patches handy, it will probably always need to be updated in the stable release, so it's easier to apply security updates as needed.

The fact that it adds a test for nextcloud makes me less hesitant to include this change into an already released stable branch, though this is still way past the branch freese :/.
