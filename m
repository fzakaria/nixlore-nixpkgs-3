From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: halive is broken
Date: Tue, 12 Apr 2016 09:38:23 +0000
Message-ID: <12659.c208817274@nixpkgs.nixlore.dev>
In-Reply-To: <12659@nixpkgs.nixlore.dev>
References: <12659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12659#issuecomment-208817274
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drat.. I was testing `nix-shell -p haskellPackages.halive` to confirm that it works, but I've had my laptop spontaneously reboot in the middle of it, and now the above command yields:

```
[deepfire@andromedae:~/src]$ nix-shell -p haskellPackages.halive
error parsing derivation â/nix/store/iv9ajs0c1gbxvsn6i3v4jnh1sfzw3921-shell.drvâ: expected string âDerive([â at /home/deepfire/.nix-profile/bin/nix-shell line 262.
```

How do I repair this?
