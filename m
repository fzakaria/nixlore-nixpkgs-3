From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passff-host: incorrect location for Firefox native messaging host manifest
Date: Sat, 28 Mar 2020 09:47:37 +0000
Message-ID: <73090.c605420801@nixpkgs.nixlore.dev>
In-Reply-To: <73090@nixpkgs.nixlore.dev>
References: <73090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73090#issuecomment-605420801
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found the following firefox package config:

https://github.com/NixOS/nixpkgs/blob/ba4e5a3f640a4a88a7d81d7a7ea84cfbdd31adf7/pkgs/applications/networking/browsers/firefox/wrapper.nix#L67-L75

I'm going to continue exploring down this avenue.
