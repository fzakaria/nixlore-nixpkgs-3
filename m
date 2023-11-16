From: "fredcy" <fredcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Thu, 16 Nov 2023 19:40:53 +0000
Message-ID: <12335.c1815197231@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-1815197231
X-GitHub-Login: fredcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same error message with the latest nix (installed today) on RHEL 7.9.  In my case installing ncsd is not an option as we use sssd (for LDAP authentication).  Is there any other workaround?
