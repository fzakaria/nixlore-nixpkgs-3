From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Sun, 21 Jun 2015 13:01:06 +0000
Message-ID: <8431.c113898105@nixpkgs.nixlore.dev>
In-Reply-To: <8431@nixpkgs.nixlore.dev>
References: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431#issuecomment-113898105
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though that test appears to pass, if you look closely you will see that certificate has "chain issues".  Look under "Additional Certificates (if supplied)", you will see that it says `Chain issues   Extra certs`.

I had also tried the `SSL Labs` tool but I preferred to link the `SSL Checker` result because in this case it is more explicit. Last time (a couple of weeks back. I think), I could "curl" that URL just fine.
