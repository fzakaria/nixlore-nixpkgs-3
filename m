From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Thu, 05 Jul 2018 19:27:47 +0000
Message-ID: <42922.c402828237@nixpkgs.nixlore.dev>
In-Reply-To: <42922@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#issuecomment-402828237
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp Updated. Also made `libpulseaudio` optional, and used the `runtimeDependencies` attribute that's respected by `autoPatchelfHook`.
