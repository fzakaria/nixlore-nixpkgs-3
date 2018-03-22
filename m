From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: 5.4.0 -> 5.4.1
Date: Thu, 22 Mar 2018 09:07:40 +0000
Message-ID: <37607.c375226186@nixpkgs.nixlore.dev>
In-Reply-To: <37607@nixpkgs.nixlore.dev>
References: <37607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37607#issuecomment-375226186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some stuff that should be changed in the expression, like changing `buildInputs` to `checkInputs`, removing the `cat` line, .... But that's independent from the update.
