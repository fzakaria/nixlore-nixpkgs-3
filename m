From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Tue, 23 Jan 2018 07:38:03 +0000
Message-ID: <34161.c359702136@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#issuecomment-359702136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think this should be called `quick-der` now.
We can add `asn2quickder` as an alias.
But then, it doesn't make sense to use `buildPythonApplication`, since `quick-der` is much more than a python executable.
I don't have enough experience to know how to package C and Python libraries at the same time. Maybe @FRidh can help.
