From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out how to install pip programs
Date: Fri, 30 Jun 2017 16:24:59 +0000
Message-ID: <26933.c312312460@nixpkgs.nixlore.dev>
In-Reply-To: <26933@nixpkgs.nixlore.dev>
References: <26933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26933#issuecomment-312312460
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omrisim210 use `buildPythonApplication`, its mentioned in the Nixpkgs manual as well though it doesn't get as much attention. `git grep buildPythonApplication` for examples.
