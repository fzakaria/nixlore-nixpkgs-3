From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb auto-load safe-path should include ${pkgs.gcc}
Date: Wed, 20 Mar 2019 23:54:21 +0000
Message-ID: <10427.c475071966@nixpkgs.nixlore.dev>
In-Reply-To: <10427@nixpkgs.nixlore.dev>
References: <10427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10427#issuecomment-475071966
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate this on aabc61049c011b40ef15c354d7d84c840d6b6a6d on NixOS 18.09. The referenced commit doesn't seem to be merged yet. Are there plans to merge it?
