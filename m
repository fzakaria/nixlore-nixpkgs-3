From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Sat, 23 Jan 2021 09:17:01 +0000
Message-ID: <63589.c765893817@nixpkgs.nixlore.dev>
In-Reply-To: <63589@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#issuecomment-765893817
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently trying to rework this, to have a central `services.mautrix.*` module, as there are ~7 Mautrix services atm. 6 of them written in Python using the exact same interface. And it seems redundant to have a module for each mautrix service.

I have done a initial PoC over here https://github.com/NixOS/nixpkgs/pull/110404 , where it requires less user interaction and can run entirely just by the config without any copy-pasting around :)
