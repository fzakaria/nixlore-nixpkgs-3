From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Mon, 23 Mar 2020 02:23:57 +0000
Message-ID: <83049.c602327662@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-602327662
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really must have firefox in the meantime, using zram and setting nix.buildCores to 1 or 2 should allow you to finish the build.
