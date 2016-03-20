From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apulse doesnt work w/ skype
Date: Sun, 20 Mar 2016 11:38:32 +0000
Message-ID: <13895.c198909536@nixpkgs.nixlore.dev>
In-Reply-To: <13895@nixpkgs.nixlore.dev>
References: <13895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13895#issuecomment-198909536
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-env -iA nixos.pkgsi686Linux.apulse`

That seems to make the difference.

Would it be possible for skype to pull in the correct apulse on its own?
