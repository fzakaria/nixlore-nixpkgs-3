From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable - luks ssh unlock bug
Date: Thu, 11 Oct 2018 20:33:46 +0000
Message-ID: <47529.c429108550@nixpkgs.nixlore.dev>
In-Reply-To: <47529@nixpkgs.nixlore.dev>
References: <47529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47529#issuecomment-429108550
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #48229 for a fix for the `cat: can't open '/crypt-ramfs/device': No such file or directory` error.

Another UX issue: after entering an incorrect passphrase, `wait_target` prints `- success` when it receives another passphrase request.
