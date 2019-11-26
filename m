From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.pantheon: port to python
Date: Tue, 26 Nov 2019 14:25:42 +0000
Message-ID: <73140.c558652721@nixpkgs.nixlore.dev>
In-Reply-To: <73140@nixpkgs.nixlore.dev>
References: <73140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73140#issuecomment-558652721
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this test has timed out on hydra on the OCR step matching the bob user's description
* https://hydra.nixos.org/build/107447356

Commented it out in 406efdb9346bc309c4a97d322bb4170a69de0c5e.
Hopefully there's no other issues with OCR, it wasn't a problem in the past.
