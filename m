From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.rabbitmq: remove stdenv.shell in su
Date: Tue, 26 Nov 2019 18:53:42 +0000
Message-ID: <74285.c558769283@nixpkgs.nixlore.dev>
In-Reply-To: <74285@nixpkgs.nixlore.dev>
References: <74285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74285#issuecomment-558769283
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test rabbitmq

---

Hmm, I think it loops forever. Probably the usage of `stdenv.shell` had its reasons :eyes:
