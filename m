From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Sun, 12 Jun 2016 20:07:53 +0000
Message-ID: <16182.c225457462@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-225457462
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I’d have to add `outputDev = "foo"` for it to work? But that gives the same error.
