From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mod_php pcre groups are broken with pcre.jit = true
Date: Sat, 11 Nov 2017 16:01:28 +0000
Message-ID: <31451.c343674821@nixpkgs.nixlore.dev>
In-Reply-To: <31451@nixpkgs.nixlore.dev>
References: <31451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31451#issuecomment-343674821
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, I rebuilt PHP with (mostly the same) upstream patch from https://github.com/php/php-src/commit/5ef10d08ec2d0823fb21ad189dacfb43d900a0b5 and that clears the issue for me as well, but am also not sure what would be the preferred solution :/.
