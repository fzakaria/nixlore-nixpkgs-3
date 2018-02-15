From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Thu, 15 Feb 2018 11:08:01 +0000
Message-ID: <34983.c365895577@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-365895577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the tests fail because 404, the number, does not longer match `<Response [404]>`, the object.
These are minor bugs, I would disable those tests using `pytest -k` option (see nixpkgs for examples) and report those upstream.
