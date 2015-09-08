From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Tue, 08 Sep 2015 15:31:43 +0000
Message-ID: <9471.c138601345@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-138601345
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the usual oom issues.

g++: internal compiler error: Segmentation fault (program as) Please submit
a full bug report, with preprocessed source if appropriate. See <
http://gcc.gnu.org/bugs.html> for instructions.

On Tue, Sep 8, 2015, 02:24 lethalman notifications@github.com wrote:

> Chromium fails to build: http://hydra.nixos.org/build/25574416 that's
> quite blocker.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-138493522.
