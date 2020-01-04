From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Sat, 04 Jan 2020 20:38:18 +0000
Message-ID: <76646.c570817952@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570817952
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is a back-compat for fromTOML that uses IFD: https://github.com/nmattia/naersk/blob/7f30aa64ce25959b0872012d990060016ae64f88/builtins/default.nix#L12-L34
