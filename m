From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.5-pip is missing bin/pip
Date: Thu, 14 Jan 2016 09:53:43 +0000
Message-ID: <12190.c171591004@nixpkgs.nixlore.dev>
In-Reply-To: <12190@nixpkgs.nixlore.dev>
References: <12190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12190#issuecomment-171591004
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also just move `bootstrapped-pip` from `buildInputs` to `propagatedBuildInputs`. That way you always have a working pip available.
