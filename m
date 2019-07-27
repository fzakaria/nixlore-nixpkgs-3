From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [security] matrix-synapse: 1.1.0 -> 1.2.1
Date: Sat, 27 Jul 2019 12:36:40 +0000
Message-ID: <65463.c515680991@nixpkgs.nixlore.dev>
In-Reply-To: <65463@nixpkgs.nixlore.dev>
References: <65463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65463#issuecomment-515680991
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog The NixOS test seems to be broken on master when running on ofborg (matrix-synapse seems to complain about not being able to connect to postgres).
It passes locally on NixOS 19.03 though.
