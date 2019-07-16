From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] Staging next
Date: Tue, 16 Jul 2019 15:01:41 +0000
Message-ID: <64892.c511855011@nixpkgs.nixlore.dev>
In-Reply-To: <64892@nixpkgs.nixlore.dev>
References: <64892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64892#issuecomment-511855011
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyyaml 5.* is fixed, however, 3.* is broken due to the libyaml 0.2.2 bump
https://github.com/yaml/pyyaml/issues/298
We should aim at getting rid of pyyaml 3. If that's not possible, we might need to keep 0.2.1 around as well.
