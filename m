From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.contextvars: 2.2 -> 2.3
Date: Mon, 30 Jul 2018 17:16:02 +0000
Message-ID: <44234.c408940870@nixpkgs.nixlore.dev>
In-Reply-To: <44234@nixpkgs.nixlore.dev>
References: <44234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44234#issuecomment-408940870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh All right, the only dependent `python37.pkgs.trio` specifies the requirement correctly, so let's just merge.
