From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Sun, 09 Feb 2020 09:38:01 +0000
Message-ID: <70910.c583824733@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-583824733
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I would think it's fine to have tensorflow_1 and tensorflow_2 and a tensorflow alias, with the restriction that libraries only depend on tensorflow. Then both can be cached but there is no package coherence problem.

There are some other special cases where we do this, e.g. Django.
