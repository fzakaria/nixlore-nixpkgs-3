From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmwareLinuxNonfree 2019-07-17 breaks iwlwifi
Date: Mon, 19 Aug 2019 18:09:26 +0000
Message-ID: <66575.c522691889@nixpkgs.nixlore.dev>
In-Reply-To: <66575@nixpkgs.nixlore.dev>
References: <66575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66575#issuecomment-522691889
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://bugs.launchpad.net/hwe-next/+bug/1834415, the fix for this issues needs kernel patches:

- https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/backport-iwlwifi.git/commit/?id=f86c47462c24135dc2cce72559629ebca8be2c7a
- https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/backport-iwlwifi.git/commit/?id=33693c2f3ae9eafcfd69d2c2977dcc8cbaf199fc
