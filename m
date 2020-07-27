From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: cross-compilation breaks when not using callPackage
Date: Mon, 27 Jul 2020 03:36:49 +0000
Message-ID: <67880.c664101625@nixpkgs.nixlore.dev>
In-Reply-To: <67880@nixpkgs.nixlore.dev>
References: <67880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67880#issuecomment-664101625
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fixed; stuff still breaks without callPackage because evil splicing, but there's nothing Meson specific about it.
