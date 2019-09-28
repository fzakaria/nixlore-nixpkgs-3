From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Sat, 28 Sep 2019 02:25:03 +0000
Message-ID: <63693.c536144660@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-536144660
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that sounds reasonable, maybe we should have another function like `mkChangedOptionModule` but without it issuing a warning
