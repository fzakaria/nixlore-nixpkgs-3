From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add `buildEnv` function for additional config on the CLI SAPI
Date: Tue, 11 Feb 2020 17:36:34 +0000
Message-ID: <79377.c584758839@nixpkgs.nixlore.dev>
In-Reply-To: <79377@nixpkgs.nixlore.dev>
References: <79377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79377#issuecomment-584758839
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh you're absolutely right, fixed!
@aanderse regarding php-fpm support: I actually added it to the php-package now, it does *not* work with our module though as this adds yet another `-c ${iniFile}` :)
