From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bean-add: init at 76945c320e6f028223e4420956c80c421c4fe74a
Date: Thu, 29 Sep 2016 17:19:54 +0000
Message-ID: <19083.c250532948@nixpkgs.nixlore.dev>
In-Reply-To: <19083@nixpkgs.nixlore.dev>
References: <19083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19083#issuecomment-250532948
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so this isn't a setuptools/distutils package. In that case, you might just want to use `stdenv.mkDerivation` and call `wrapPythonProgram`.
