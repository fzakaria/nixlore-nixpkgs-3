From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Tue, 01 May 2018 20:34:14 +0000
Message-ID: <39823.c385781670@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385781670
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin what do you think of using baseNameOf s3url as the default instead? I want to keep a default to avoid breaking back-compat. IMO it's being used outside of nixpkgs in private repositories.
