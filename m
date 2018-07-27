From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Fri, 27 Jul 2018 13:59:36 +0000
Message-ID: <44091.c408427065@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-408427065
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel are you using `dependency:go-offline`? Or what other approach are you exploring?

There are 2 existing attempts using `dependency:go-offline`:

* https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-346225816
* https://github.com/icetan/mavenix
