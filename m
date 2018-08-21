From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 21 Aug 2018 11:20:03 +0000
Message-ID: <44621.c414640416@nixpkgs.nixlore.dev>
In-Reply-To: <44621@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#issuecomment-414640416
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you test if this branch which removes the rest of `nativeBuildInputs = with buildPackages; [ ... ]` stuff: https://github.com/dezgeg/nixpkgs/tree/call-package-in-nixos with cross nixos?
