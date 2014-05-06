From: "pietern" <pietern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-wrapper broken by recent re-factoring
Date: Tue, 06 May 2014 00:31:39 +0000
Message-ID: <1826.c42256766@nixpkgs.nixlore.dev>
In-Reply-To: <1826@nixpkgs.nixlore.dev>
References: <1826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1826#issuecomment-42256766
X-GitHub-Login: pietern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the wrapper derivation shows that setuptools isn't even included as input parameter.

See: https://gist.github.com/anonymous/acb2bc67995191159a51
