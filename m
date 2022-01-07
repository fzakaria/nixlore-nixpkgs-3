From: "Informatic" <Informatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chef-dk is broken and missing some utils
Date: Fri, 07 Jan 2022 08:58:26 +0000
Message-ID: <70171.c1007241284@nixpkgs.nixlore.dev>
In-Reply-To: <70171@nixpkgs.nixlore.dev>
References: <70171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-1007241284
X-GitHub-Login: Informatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can do that next week. IIRC `bundlerApp`/`bundlerEnv` changes behaviour depending on existence of `version` param. If it is missing, it'll be pulled in from relevant gemfiles in `gemdir` anyways.
