From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Mon, 08 Jun 2020 11:39:59 +0000
Message-ID: <77714.c640550434@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-640550434
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR was merged prematurely. 
Instead of making a fixup PR (https://github.com/NixOS/nixpkgs/pull/89588) what should have happened is that the changes from that PR should have been incorporated here _before_ merging.

Of course I understand that we all make mistakes, but @evanjs even explicitly stated in the PR body that this broke Python 2.7 compatibility.
