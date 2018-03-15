From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoc-full depends on Java
Date: Thu, 15 Mar 2018 10:51:15 +0000
Message-ID: <37045.c373335954@nixpkgs.nixlore.dev>
In-Reply-To: <37045@nixpkgs.nixlore.dev>
References: <37045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37045#issuecomment-373335954
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If enableStandardFeatures is true, you should get java. Setting disableJava then enables standard features except those requiring java.

I'm not sure if doing this (per package) is a good idea though. Isn't this the start of a new whack-a-mole game?
