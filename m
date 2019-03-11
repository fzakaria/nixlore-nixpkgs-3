From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a common mkOverride for python
Date: Mon, 11 Mar 2019 07:29:56 +0000
Message-ID: <57124.c471431988@nixpkgs.nixlore.dev>
In-Reply-To: <57124@nixpkgs.nixlore.dev>
References: <57124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57124#issuecomment-471431988
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a function like that will imply that changing version is sufficient to get a working package, while that is not true at all. Therefore, I am against exposing such a common function.
