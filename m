From: "sheeldotme" <sheeldotme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sh: ps: command not found on darwin
Date: Wed, 10 Apr 2019 23:50:50 +0000
Message-ID: <59289.c481913516@nixpkgs.nixlore.dev>
In-Reply-To: <59289@nixpkgs.nixlore.dev>
References: <59289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59289#issuecomment-481913516
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to do the trick, thank you!  As cmake seems to rely on ps being available (or else it outputs that message) should it not be specified as an input to cmake?
