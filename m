From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: installing tmsu fails because of fuse buildInput
Date: Mon, 05 Mar 2018 19:03:43 +0000
Message-ID: <36346.c370526862@nixpkgs.nixlore.dev>
In-Reply-To: <36346@nixpkgs.nixlore.dev>
References: <36346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36346#issuecomment-370526862
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we don’t have osxfuse packaged yet. This gets difficult because we don’t have a way to install kernel drivers yet.

/cc @lnl7

And lnl7/nix-darwin#54
