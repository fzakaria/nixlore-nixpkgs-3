From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHD doesn't work.
Date: Fri, 23 Jun 2017 02:12:48 +0000
Message-ID: <26776.c310551606@nixpkgs.nixlore.dev>
In-Reply-To: <26776@nixpkgs.nixlore.dev>
References: <26776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26776#issuecomment-310551606
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: He provided `authorizedKeys`, so it should work without setting a root password. We even have [tests](https://github.com/NixOS/nixpkgs/blob/6fb9f892382b4b091fc9edcae00e2eb4c0729bda/nixos/tests/openssh.nix) doing exactly that, but without the installer CD `import`, so I'm guessing the real issue here could be the latter.
