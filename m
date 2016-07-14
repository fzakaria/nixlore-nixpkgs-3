From: "heilkn" <heilkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LiE: init at 2.2.2
Date: Thu, 14 Jul 2016 12:28:04 +0000
Message-ID: <16628.c232651244@nixpkgs.nixlore.dev>
In-Reply-To: <16628@nixpkgs.nixlore.dev>
References: <16628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16628#issuecomment-232651244
X-GitHub-Login: heilkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

Sorry for bringing this up again. During installation phase the file INFO.a was forgotten to be copied to $out.  At the moment many builtin functions are not available rigth now. For example start lie
`% lie`
and then run
`> max_sub(B3)`
this should not return an error but a list of sub algebras.

Please consider to merge heilkn:lie again.

I'm sorry for the inconvenience.

Kind regards

Konstantin
