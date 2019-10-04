From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: init at unstable-2017-01-08
Date: Fri, 04 Oct 2019 10:14:43 +0000
Message-ID: <70365.c538338953@nixpkgs.nixlore.dev>
In-Reply-To: <70365@nixpkgs.nixlore.dev>
References: <70365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70365#issuecomment-538338953
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an obscure module compared to `mod_perl` so I woulda just recommend documenting how to enable it via the `extraModules` option. Personally I've been trying to cut down on the code in that module and clean it up as it's fairly difficult to understand for those new to the nix language.
