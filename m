From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webpack CLI requires webpack-cli
Date: Sun, 28 Nov 2021 22:57:55 +0000
Message-ID: <42275.c981168616@nixpkgs.nixlore.dev>
In-Reply-To: <42275@nixpkgs.nixlore.dev>
References: <42275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42275#issuecomment-981168616
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is preventing me from updating a different package (furo), since it now depends on webpack. I tried to fix webpack but didn't manage to do so. Maybe the `NODE_PATH` works differently to how it used to work?
