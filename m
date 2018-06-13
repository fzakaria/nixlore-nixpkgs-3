From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: add support for frameworks
Date: Wed, 13 Jun 2018 06:14:40 +0000
Message-ID: <41914.c396825503@nixpkgs.nixlore.dev>
In-Reply-To: <41914@nixpkgs.nixlore.dev>
References: <41914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41914#issuecomment-396825503
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/41911/files#diff-4746b81564a01e241a84d455575437e7R60 for example of somewhere where `NIX_LDFLAGS` had to be added, but `NIX_CFLAGS_COMPILE` already had the right values.
