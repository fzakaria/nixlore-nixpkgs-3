From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Wed, 20 May 2015 14:03:04 +0000
Message-ID: <7891.c103897982@nixpkgs.nixlore.dev>
In-Reply-To: <7891@nixpkgs.nixlore.dev>
References: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891#issuecomment-103897982
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you also face the hijacking warnings?
```
$ gpg2 --decrypt /tmp/test.txt.gpg 

You need a passphrase to unlock the secret key for
user: "Damien Cassou <damien@cassou.me>"
4096-bit RSA key, ID 0DB0F7D4, created 2015-04-17 (main key ID F5DCE914)

gpg: WARNING: The GNOME keyring manager hijacked the GnuPG agent.
gpg: WARNING: GnuPG will not work properly - please configure that tool to not interfere with the GnuPG system!
gpg: encrypted with 4096-bit RSA key, ID 0DB0F7D4, created 2015-04-17
      "Damien Cassou <damien@cassou.me>"
```
