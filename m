From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.12 -> 0.5.15
Date: Thu, 26 Dec 2019 17:37:19 +0000
Message-ID: <76276.c569099063@nixpkgs.nixlore.dev>
In-Reply-To: <76276@nixpkgs.nixlore.dev>
References: <76276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76276#issuecomment-569099063
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akru should we remove the `dev` output from 

```nix
  outputs = [ "out" "dev" ];
```
?

---
*EDIT*: answered my own question.
