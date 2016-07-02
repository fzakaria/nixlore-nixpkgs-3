From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maphosts: init at 1.1.1
Date: Sat, 02 Jul 2016 15:53:52 +0000
Message-ID: <16594.c230108433@nixpkgs.nixlore.dev>
In-Reply-To: <16594@nixpkgs.nixlore.dev>
References: <16594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16594#issuecomment-230108433
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten one way to do it is wrap the buildEnv in another derivation to expose just the binary you want. See the `cide` package for example.
