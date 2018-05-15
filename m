From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove cruft from platform descriptions
Date: Tue, 15 May 2018 00:14:56 +0000
Message-ID: <34274.c389002193@nixpkgs.nixlore.dev>
In-Reply-To: <34274@nixpkgs.nixlore.dev>
References: <34274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34274#issuecomment-389002193
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a bunch of changes so this is now true. All the examples contain at most `config`, `platform`, and additional platform-specific flags like `useIosPrebuilt` that are new and don't overlap. Yay!
