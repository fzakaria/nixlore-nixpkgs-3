From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups service: Automatically detect Gutenprint in drivers
Date: Wed, 23 Aug 2017 21:40:28 +0000
Message-ID: <28423.c324470407@nixpkgs.nixlore.dev>
In-Reply-To: <28423@nixpkgs.nixlore.dev>
References: <28423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28423#issuecomment-324470407
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I'm okay with the general idea but let's not depend on a package name. Instead, add a `meta` attribute like `isGutenprint` and check it.
