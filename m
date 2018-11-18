From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 22:48:43 +0000
Message-ID: <50527.c439733129@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439733129
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing `meson test` has, it accepts extra arguments. For example, I can filter the tests or wrap them in `xvfb-run`: http://mesonbuild.com/Unit-tests.html#testing-tool
