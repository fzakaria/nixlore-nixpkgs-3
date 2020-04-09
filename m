From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 09 Apr 2020 22:08:37 +0000
Message-ID: <84522.c611776749@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-611776749
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another consideration is that the -hardened patch set tweaks defaults other than the ones the hardened profile set previously, so keeping only some of the redundant ones would lead to an inconsistent state with vanilla vs. hardened kernels, but duplicating every single tweaked default from the patch set in the profile feels like a waste of resources.

See also: https://github.com/anthraxx/linux-hardened/issues/28
