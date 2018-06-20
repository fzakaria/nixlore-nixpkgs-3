From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Wed, 20 Jun 2018 12:30:34 +0000
Message-ID: <42291.c398731757@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398731757
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for no good reason

The reason is that GNOME, like other desktop environments, tries to provide an integrated solution, including a key management.

This really should not be a problem, unless you want to use a different keyring. Then it should be easy to disable.
