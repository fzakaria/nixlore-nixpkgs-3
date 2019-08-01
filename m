From: "andrestylianos" <andrestylianos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.12.2 -> 0.12.4
Date: Thu, 01 Aug 2019 08:35:33 +0000
Message-ID: <63013.c517185804@nixpkgs.nixlore.dev>
In-Reply-To: <63013@nixpkgs.nixlore.dev>
References: <63013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63013#issuecomment-517185804
X-GitHub-Login: andrestylianos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @gazally, and sorry for the delay in updating this. I've removed `sum256dir` in the `postBuild` step which seemed to be the correct place to do it, but since I'm not very experienced with nix please let me know if I should have done it another way.
