From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rendersvg: init at 0.7.0
Date: Mon, 05 Aug 2019 11:28:22 +0000
Message-ID: <52433.c518196542@nixpkgs.nixlore.dev>
In-Reply-To: <52433@nixpkgs.nixlore.dev>
References: <52433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52433#issuecomment-518196542
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse Yeah the documentation for `nativeBuildInputs` is horrible, in my opinion. Here is how it was explained to me, though:

> Dependencies that are run during build should go to nativeBuildInputs, runtime dependencies go to buildInputs

So build system tools like `cmake`, `pkgconfig`, `bison`, `flex`, etc... should go in `nativeBuildInputs`. I hope that clarifies for you!
