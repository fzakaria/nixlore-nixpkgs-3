From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 0.9.4 -> 0.13.0
Date: Sun, 12 Jun 2016 15:06:02 +0000
Message-ID: <16172.c225440787@nixpkgs.nixlore.dev>
In-Reply-To: <16172@nixpkgs.nixlore.dev>
References: <16172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16172#issuecomment-225440787
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you're right. I've created `libs.json` to have _backward compatible_ set of `goPackages` with all of its pros and cons. But now the decision to reuse dependencies should be left to package maintainers.
