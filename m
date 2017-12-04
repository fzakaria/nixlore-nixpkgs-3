From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: support multiple overrides
Date: Mon, 04 Dec 2017 19:40:16 +0000
Message-ID: <32318.c349081357@nixpkgs.nixlore.dev>
In-Reply-To: <32318@nixpkgs.nixlore.dev>
References: <32318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32318#issuecomment-349081357
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh It was that easy :-o And it works with my example use case (layers of overrides due to separation of concerns).

Thanks!

In general, is there any reason to use any other override method than ``overridePythonAttrs`` with ``buildPythonPackage`` created derivations? And is there known dangers from overusing that? (Beyond possibly slowing down the initial evaluation?)
