From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: disable parallel check, fix
Date: Tue, 27 Nov 2018 18:46:38 +0000
Message-ID: <51120.c442171972@nixpkgs.nixlore.dev>
In-Reply-To: <51120@nixpkgs.nixlore.dev>
References: <51120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51120#issuecomment-442171972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51120&attempt_id=486a60c9-2731-4e0a-a8e9-045925a090ab)

Attempted: libical

Partial log (click to expand)
```
54/56 Test #54: libical-glib-recurrence-type .....   Passed    0.12 sec
      Start 55: libical-glib-timezone
55/56 Test #55: libical-glib-timezone ............   Passed    0.13 sec
      Start 56: libical-glib-value
56/56 Test #56: libical-glib-value ...............   Passed    0.12 sec

100% tests passed, 0 tests failed out of 56

Total Test time (real) =  10.98 sec
/nix/store/ri2ql8s4sv4an35amw3ka5rn74s2qh8n-libical-3.0.4
```
