From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of Erlang interpreters and even more top-level attributes for them
Date: Mon, 20 Mar 2017 13:40:19 +0000
Message-ID: <24047.c287761584@nixpkgs.nixlore.dev>
In-Reply-To: <24047@nixpkgs.nixlore.dev>
References: <24047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24047#issuecomment-287761584
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I just compiled yaws on Erlang R18, and all seems to work. Furthermore, the yaws project page states that the project can be compiled with any version of Erlang past R16B01. Therefore, we could remove R17 if we switch over yaws to R18.

A PR is open here: https://github.com/NixOS/nixpkgs/pull/24122
