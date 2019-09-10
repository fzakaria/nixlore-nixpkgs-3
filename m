From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot start libreoffice after installation
Date: Tue, 10 Sep 2019 07:18:40 +0000
Message-ID: <67933.c529806483@nixpkgs.nixlore.dev>
In-Reply-To: <67933@nixpkgs.nixlore.dev>
References: <67933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67933#issuecomment-529806483
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing it has to do with this:
```
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
```

Could you try without that file (temporarily)?
