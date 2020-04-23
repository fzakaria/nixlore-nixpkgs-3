From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] linux: really remove 5.5
Date: Thu, 23 Apr 2020 18:46:36 +0000
Message-ID: <85845.c618585740@nixpkgs.nixlore.dev>
In-Reply-To: <85845@nixpkgs.nixlore.dev>
References: <85845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85845#issuecomment-618585740
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus can I propose you add running the (quick) ofborg evaluator as part of your release process?

I'm assuming it's somewhat automated.

This nix expression:

 * https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix

Can be run like a script (wild!)

Assuming you end up running some tests at the end of your changes, you could run `.../ofborg/src/outpaths.nix` at the end. It would have failed in this instance.

No one would end up knowing if you don't or can't, though now you know it's a possibility :slightly_smiling_face: .
