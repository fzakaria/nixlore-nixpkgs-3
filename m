From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 1.0.3 -> 2.0.0
Date: Wed, 15 Jan 2020 15:43:43 +0000
Message-ID: <77722.c574718843@nixpkgs.nixlore.dev>
In-Reply-To: <77722@nixpkgs.nixlore.dev>
References: <77722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77722#issuecomment-574718843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tests/test_docs.py` seems to be skipped even with `export PATH=${docutils}/bin:$PATH`.

Does it work if you add docutils to `checkInputs`?
