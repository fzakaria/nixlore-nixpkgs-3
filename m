From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 22 Jul 2017 09:49:06 +0000
Message-ID: <27319.c317171712@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317171712
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp it would not be possible to both provide an interface without the `{ args, val }` structure, and provide access to the `{ args, val }` structure for overriding without separating the concepts of the inner and outer fixed points. Having that structure for overriding is essential to unifying the concepts of `override` and `extend`

Edit: spelling.
