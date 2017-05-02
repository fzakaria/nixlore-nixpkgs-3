From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: clean up old versions of packages
Date: Tue, 02 May 2017 07:31:27 +0000
Message-ID: <25375.c298527000@nixpkgs.nixlore.dev>
In-Reply-To: <25375@nixpkgs.nixlore.dev>
References: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-298527000
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>- Django 1.9 is officially not maintained since april so it would make sense to drop it.
>- Django 1.8 will be maintained upstream until the end of 2018 so there is no objection keeping it.

django_hijack currently uses 1.9 (I don't use it, but hit an evaluation
problem). Is there an update for it, or should it use 1.8?
