From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crontab not able to read a user crontab from a file
Date: Tue, 01 Mar 2016 19:08:17 +0000
Message-ID: <7730.c190855435@nixpkgs.nixlore.dev>
In-Reply-To: <7730@nixpkgs.nixlore.dev>
References: <7730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7730#issuecomment-190855435
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is crontab installed as a suid wrapper ? Installing `nix-env -iA nixos.cron` 
and then running:

```
$ crontab -e
/var/cron: No such file or directory
/var/cron: mkdir: Permission denied
```
