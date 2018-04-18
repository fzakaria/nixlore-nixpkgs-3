From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix install script errors on high sierra 10.13.4 (17E199)
Date: Wed, 18 Apr 2018 19:34:47 +0000
Message-ID: <39115.c382503650@nixpkgs.nixlore.dev>
In-Reply-To: <39115@nixpkgs.nixlore.dev>
References: <39115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39115#issuecomment-382503650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @matthewbauer! We do use JAMF so I'd suspect that.
```
$ umask
022
$ spctl --status
assessments enabled
```
