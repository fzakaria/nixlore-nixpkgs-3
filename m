From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5 should support the kernel keyring
Date: Fri, 13 Jul 2018 19:04:26 +0000
Message-ID: <43289.c404924894@nixpkgs.nixlore.dev>
In-Reply-To: <43289@nixpkgs.nixlore.dev>
References: <43289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43289#issuecomment-404924894
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you set ```fetchurl = fetchurlBoot``` for keyutils I think it will break this cycle.
