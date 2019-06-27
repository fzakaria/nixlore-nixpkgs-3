From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken PostgreSQL with plugins
Date: Thu, 27 Jun 2019 04:00:32 +0000
Message-ID: <63805.c506147294@nixpkgs.nixlore.dev>
In-Reply-To: <63805@nixpkgs.nixlore.dev>
References: <63805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63805#issuecomment-506147294
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change is sufficient to pass the test:

* https://github.com/coreyoconnor/nixpkgs/commit/2d0eec7962a54cc221537f9b8f49501eda2b8c46

that only changes postgis. Would other extensions require a similar change?
