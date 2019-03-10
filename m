From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Sun, 10 Mar 2019 10:15:26 +0000
Message-ID: <26561.c471274539@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-471274539
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still use `extend` quite frequently because I'm lazy and it's convenient. But yea, any time the package set could conceivably require further modifications, I raise my diligence and always use `override`
