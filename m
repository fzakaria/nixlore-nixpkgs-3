From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Sat, 08 Feb 2020 11:49:32 +0000
Message-ID: <79469.c583729461@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-583729461
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidtwco thanks for the report.

I couldn't find any documentation upstream on this behavior. Do you have a link to any? If not, do you have a list of rules you know that should be applied to values in `phpEnv`?
