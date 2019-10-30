From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Custom ACME endpoint
Date: Wed, 30 Oct 2019 10:11:18 +0000
Message-ID: <72007.c547828328@nixpkgs.nixlore.dev>
In-Reply-To: <72007@nixpkgs.nixlore.dev>
References: <72007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72007#issuecomment-547828328
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we refactor the production option to influence server, or maybe just deprecate it alltogether?

Yup, good idea.

Just updated the PR. It now deprecates the production option.
