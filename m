From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 01:07:20 +0000
Message-ID: <14680.c278197146@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278197146
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I just tried your instructions on Ubuntu 16.04, and the last step fails with:

```
starting systemd...
Trying to run as user instance, but the system has not been booted with systemd.
```

Are there some steps omitted? At what point do I specify what partition I'm installing onto?
