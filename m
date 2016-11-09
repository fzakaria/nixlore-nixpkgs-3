From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Wed, 09 Nov 2016 16:17:19 +0000
Message-ID: <18538.c259454612@nixpkgs.nixlore.dev>
In-Reply-To: <18538@nixpkgs.nixlore.dev>
References: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538#issuecomment-259454612
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#10721 is resolved now. @stapelberg, could you try `overrideAttrs` with `separateDebugInfo = true`?
