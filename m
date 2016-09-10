From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow passing extra paths to non-python packages into python.buildEnv.
Date: Sat, 10 Sep 2016 16:54:02 +0000
Message-ID: <18273.c246122472@nixpkgs.nixlore.dev>
In-Reply-To: <18273@nixpkgs.nixlore.dev>
References: <18273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18273#issuecomment-246122472
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs actually, I think it won't. While with Python packages we use `propagatedBuildInputs` a lot, that is not the case with other dependencies. Those are most often only build dependencies and therefore wouldn't show up in the env.
