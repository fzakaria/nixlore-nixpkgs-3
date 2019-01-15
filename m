From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Tue, 15 Jan 2019 08:52:51 +0000
Message-ID: <53816.c454313148@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-454313148
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau that tool looks quite nice. I suppose we could put the code to inject in `$out/nix-support`, however, consider this can also be used for executables, I think it would be better to inject the actual code instead of a path, because there one might want to inject different things.
