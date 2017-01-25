From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Wed, 25 Jan 2017 19:50:17 +0000
Message-ID: <14829.c275213766@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-275213766
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any real preference over what the default Coq version is.  I know that `fiat` doesn't build with it yet, but since the user can always choose an explicit version, we can make the default 8.6.
