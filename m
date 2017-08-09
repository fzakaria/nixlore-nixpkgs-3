From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad permissions on /tmp in disk images we build
Date: Wed, 09 Aug 2017 03:07:57 +0000
Message-ID: <28055.c321139997@nixpkgs.nixlore.dev>
In-Reply-To: <28055@nixpkgs.nixlore.dev>
References: <28055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28055#issuecomment-321139997
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the culprit is `cptofs` in LKL. I opened an issue there (https://github.com/lkl/linux/issues/364) and will see what they say, or fix it myself if nobody bites.
