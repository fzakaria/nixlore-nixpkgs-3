From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Wed, 21 Aug 2019 14:41:53 +0000
Message-ID: <63693.c523488239@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-523488239
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe even only disallow referring to the old option if it has a different type than the new one
