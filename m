From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 16 Nov 2018 08:24:47 +0000
Message-ID: <41261.c439317473@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-439317473
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli you should look into the python output.

nix-build -A pythonPackages.mininet-python  ~/nixpkgs
```

fd . /nix/store/mw4dijv66zmwcg2q634k195pz09l2ldg-mininet-2.3.0d4-py                                                                                                                                                                           
/nix/store/mw4dijv66zmwcg2q634k195pz09l2ldg-mininet-2.3.0d4-py/bin
/nix/store/mw4dijv66zmwcg2q634k195pz09l2ldg-mininet-2.3.0d4-py/bin/mn
/nix/store/mw4dijv66zmwcg2q634k195pz09l2ldg-mininet-2.3.0d4-py/lib

```
