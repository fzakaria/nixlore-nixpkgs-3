From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R cannot find 'cstdlib' header on Darwin
Date: Wed, 07 Feb 2018 00:33:03 +0000
Message-ID: <34615.c363614389@nixpkgs.nixlore.dev>
In-Reply-To: <34615@nixpkgs.nixlore.dev>
References: <34615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34615#issuecomment-363614389
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! That explains the issue, linux would probably have the same problem but with stdc++.
