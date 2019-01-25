From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elvish: a small fixup
Date: Fri, 25 Jan 2019 00:29:05 +0000
Message-ID: <54531.c457410248@nixpkgs.nixlore.dev>
In-Reply-To: <54531@nixpkgs.nixlore.dev>
References: <54531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54531#issuecomment-457410248
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`name` will default to the values of attributes `pname = "elvish"` and `version = "0.12";` when both are present.
