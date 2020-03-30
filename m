From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python remove setuptools check with pytest
Date: Mon, 30 Mar 2020 09:34:10 +0000
Message-ID: <83759.c605890913@nixpkgs.nixlore.dev>
In-Reply-To: <83759@nixpkgs.nixlore.dev>
References: <83759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83759#issuecomment-605890913
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe have `doCheck` enabled by default but no default `checkPhase`. It would be quite a backwards-incompatible change though, but we're going there regardless. First need to double-check what setuptools is doing. Also, many projects are now switching to `pyproject.toml`, and then you need to explicitly define one anyway.
