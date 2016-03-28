From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outdated JRE
Date: Mon, 28 Mar 2016 14:54:59 +0000
Message-ID: <11353.c202426185@nixpkgs.nixlore.dev>
In-Reply-To: <11353@nixpkgs.nixlore.dev>
References: <11353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11353#issuecomment-202426185
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we rename `jrePlugin` to `oracleJrePlugin` and make `jrePlugin` an alias for `icedtea_web`? If so, we should also rename `cfg.jre`.
