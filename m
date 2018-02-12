From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 20:45:37 +0000
Message-ID: <34899.c365056137@nixpkgs.nixlore.dev>
In-Reply-To: <34899@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#issuecomment-365056137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made it work by adding `gobjectIntrospection` to `buildInputs`.
EDIT: It even works when it's in `nativeBuildInputs`.
