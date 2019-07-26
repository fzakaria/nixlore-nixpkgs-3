From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.3.7 > 2.3.7.1
Date: Fri, 26 Jul 2019 15:37:32 +0000
Message-ID: <65371.c515500665@nixpkgs.nixlore.dev>
In-Reply-To: <65371@nixpkgs.nixlore.dev>
References: <65371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65371#issuecomment-515500665
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! The previous commit broke my IMAP server and it took me a few days to realize, since the sieve plugin was failing at runtime rather than at start-up.
