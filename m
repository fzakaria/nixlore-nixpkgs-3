From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils conflicts with itself (due to .dev output)
Date: Thu, 22 Sep 2016 20:10:13 +0000
Message-ID: <18839.c249014082@nixpkgs.nixlore.dev>
In-Reply-To: <18839@nixpkgs.nixlore.dev>
References: <18839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18839#issuecomment-249014082
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick grep seems to indicate that the dev output is only used for headers `${binutils.dev}/include`
