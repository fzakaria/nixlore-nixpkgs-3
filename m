From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Thu, 02 Aug 2018 23:08:27 +0000
Message-ID: <43833.c410095464@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-410095464
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh sure, but that's not a breaking change as flags weren't accepted before?

Yeah but the patchShebangAuto I think could cause issues. They should be easily correctable though - just add what's missing from nativeBuildInputs to buildInputs - just not sure how extensive the reliance on nativeBuildInputs for auto patchshebangs is.
