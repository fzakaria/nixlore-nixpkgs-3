From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper doesn't process @option files
Date: Wed, 19 Oct 2016 13:15:01 +0000
Message-ID: <19680.c254808678@nixpkgs.nixlore.dev>
In-Reply-To: <19680@nixpkgs.nixlore.dev>
References: <19680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19680#issuecomment-254808678
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets rid of the cc wrapper and the ld wrapper could probably be removed by adding a simple patch to ld (haven't checked that yet though)
