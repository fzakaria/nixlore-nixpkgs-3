From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: argh: disable tests on darwin
Date: Sun, 22 Nov 2015 09:18:18 +0000
Message-ID: <10569.c158738688@nixpkgs.nixlore.dev>
In-Reply-To: <10569@nixpkgs.nixlore.dev>
References: <10569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10569#issuecomment-158738688
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails because it doesn't have locales. How does darwin get utf8 locales?
