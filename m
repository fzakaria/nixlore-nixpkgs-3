From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: always test the generated configuration
Date: Fri, 22 Mar 2019 17:10:00 +0000
Message-ID: <58033.c475702558@nixpkgs.nixlore.dev>
In-Reply-To: <58033@nixpkgs.nixlore.dev>
References: <58033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58033#issuecomment-475702558
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth 
```nix
{
  nativeBuildInputs = [ httpd ];
  checkPhase = ''
    apachectl ...
  '';
}
```
should work though
