From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak os prober test
Date: Tue, 31 Mar 2020 23:04:34 +0000
Message-ID: <83894.c606930425@nixpkgs.nixlore.dev>
In-Reply-To: <83894@nixpkgs.nixlore.dev>
References: <83894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83894#issuecomment-606930425
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically the first commit also fixes issues on stable, and it's always nice to have the test fixed on stable so we could more easily run it should an os-prober change need to be backported, so I've just backported as fe6052f24b5 and f1fcd3040fc for 20.03 :) Thank you for the heads' up!
