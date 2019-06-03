From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in infinite recursion
Date: Mon, 03 Jun 2019 21:06:19 +0000
Message-ID: <62589.c498426693@nixpkgs.nixlore.dev>
In-Reply-To: <62589@nixpkgs.nixlore.dev>
References: <62589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62589#issuecomment-498426693
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer, ah, yes, it is.

I am seeing this now with the "ellipsis" fix from that issue already in place (which was needed to make it work at all since I filed that issue).
