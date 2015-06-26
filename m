From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix: removed recipient_delimiter support
Date: Fri, 26 Jun 2015 12:14:13 +0000
Message-ID: <8508.c115657781@nixpkgs.nixlore.dev>
In-Reply-To: <8508@nixpkgs.nixlore.dev>
References: <8508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8508#issuecomment-115657781
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing I have submitted a patch to fix this at #8520. The camel case actually was the error. I just did not want to fast fire and re-add something that has been removed shortly without further consolidation.
