From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: make patchable
Date: Fri, 18 Dec 2026 14:04:33 +0000
Message-ID: <604220.c7842679544@nixpkgs.nixlore.dev>
In-Reply-To: <604220@nixpkgs.nixlore.dev>
References: <604220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604220#issuecomment-7842679544
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218140433.iMo_k8IT5Bjg85GiLI7Fb9TM2wKUVRJF25vwH12yW60@z>

> Isn't this a case where `finalAttrs` should be used?

I guess it could be, but in this case that would feel a bit shoehorned and convoluted, because it would require routing `npmDepsHash` through the main derivation as well ..
