From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: resume download of curl exits with status code 18
Date: Fri, 03 Oct 2014 10:14:29 +0000
Message-ID: <4350.c57777334@nixpkgs.nixlore.dev>
In-Reply-To: <4350@nixpkgs.nixlore.dev>
References: <4350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4350#issuecomment-57777334
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have --retry 3 in the builder.
