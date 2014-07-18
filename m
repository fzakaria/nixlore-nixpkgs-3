From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django error
Date: Fri, 18 Jul 2014 04:04:10 +0000
Message-ID: <3139.c49393496@nixpkgs.nixlore.dev>
In-Reply-To: <3139@nixpkgs.nixlore.dev>
References: <3139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3139#issuecomment-49393496
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this as well. Fixed if I use

```
DJANGO_SETTINGS_MODULE=test.settings ./manage.py runserver
```
