From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.flask-pymongo: 2.2.0 -> 2.3.0
Date: Tue, 07 May 2019 21:29:25 +0000
Message-ID: <61024.c490262313@nixpkgs.nixlore.dev>
In-Reply-To: <61024@nixpkgs.nixlore.dev>
References: <61024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61024#issuecomment-490262313
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dcrosta/flask-pymongo/blob/master/docs/index.rst#history-and-contributors

> - 2.3.0: April 24, 2019

>  - Update version compatibility matrix in tests, drop official support for
    PyMongo less than 3.3.x.

Version compatibility with actual mongoDB is to be investigated, but we don't have `PyMongo` less than `3.3.x` (`3.7.2` currently) so this should be harmless.
