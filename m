From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: get rid of `--prefix PYTHONPATH`
Date: Thu, 11 Apr 2019 11:09:22 +0000
Message-ID: <22688.c482071224@nixpkgs.nixlore.dev>
In-Reply-To: <22688@nixpkgs.nixlore.dev>
References: <22688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22688#issuecomment-482071224
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It's a design goal that it does not, but as it is more or less identical to `buildPythonPackage` it does.~

Note also that here you seem to want to use `nix run` instead.
