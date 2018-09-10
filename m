From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why was `safe-money` renamed to `safe-money_0_7`?
Date: Mon, 10 Sep 2018 09:17:47 +0000
Message-ID: <46467.c419845534@nixpkgs.nixlore.dev>
In-Reply-To: <46467@nixpkgs.nixlore.dev>
References: <46467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46467#issuecomment-419845534
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`safe-money-0.7` isn't in any Stackage LTS snapshot yet.    so another option we could choose is to remove the `safe-money-{aeson,ceral,serialise,xmlbf}` packages for now.
