From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvxopt: 1.1.7 -> 1.1.9, add optional extensions
Date: Thu, 12 Apr 2018 11:32:15 +0000
Message-ID: <38780.c380773875@nixpkgs.nixlore.dev>
In-Reply-To: <38780@nixpkgs.nixlore.dev>
References: <38780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38780#issuecomment-380773875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38780&attempt_id=aa96d5e7-0374-4ea0-82b5-c606c36caec2)

Attempted: python2.pkgs.cvxopt, python3.pkgs.cvxopt

Partial log (click to expand)
```
 3: -2.4676e+02 -2.4620e+02  4e+00  3e-01  5e-15
 4: -2.4543e+02 -2.4547e+02  1e+00  8e-02  8e-15
 5: -2.4515e+02 -2.4527e+02  5e-01  2e-02  1e-14
 6: -2.4510e+02 -2.4517e+02  1e-01  3e-03  2e-14
 7: -2.4512e+02 -2.4515e+02  3e-02  3e-04  4e-14
 8: -2.4514e+02 -2.4514e+02  6e-03  6e-05  5e-14
 9: -2.4514e+02 -2.4514e+02  1e-03  7e-06  1e-13
10: -2.4514e+02 -2.4514e+02  2e-04  1e-06  2e-13
11: -2.4514e+02 -2.4514e+02  1e-05  4e-16  4e-13
Optimal solution found.
```
