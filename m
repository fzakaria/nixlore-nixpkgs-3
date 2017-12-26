From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Tue, 26 Dec 2017 17:27:08 +0000
Message-ID: <32866.c353992357@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-353992357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not really test it. Orca suggests xw driver, which is not built on Nix because it requires some GUI toolkit or something (https://github.com/brltty/brltty/blob/8d0c5c3dc4a22dcc85f5a129e73388375405521e/configure.ac#L1527).

For help, you probably need to have `yelp` installed.
