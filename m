From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-slugify: fixes tests
Date: Fri, 15 Sep 2017 19:11:14 +0000
Message-ID: <29428.c329874093@nixpkgs.nixlore.dev>
In-Reply-To: <29428@nixpkgs.nixlore.dev>
References: <29428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29428#issuecomment-329874093
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awesome-slugify test fix that was using numero sign which is now decoded by unidecode in latest release to "No.". from unidecode changelog: Add U+2116 NUMERO SIGN (thanks to Alan Davidson). all dependent packages build successfully now.
