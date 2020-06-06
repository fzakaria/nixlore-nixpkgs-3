From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme module does not renew certificates obtained from the staging server
Date: Sat, 06 Jun 2020 12:41:45 +0000
Message-ID: <83800.c640054918@nixpkgs.nixlore.dev>
In-Reply-To: <83800@nixpkgs.nixlore.dev>
References: <83800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83800#issuecomment-640054918
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we include the server option in the hash for the cert data it should be possible to fix this.
