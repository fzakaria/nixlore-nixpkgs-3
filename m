From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Tue, 27 Nov 2018 13:13:03 +0000
Message-ID: <51072.c442053285@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442053285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=5daa67cb-b709-4d13-9ecf-44c1d37a6397)

Attempted: gitaly, gitlab, gitlab-runner, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin/bin
patching script interpreter paths in /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin
checking for references to /build in /nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/6hpw47iv6rd1nyl7liz34mzmvlmjxsn3-gitaly-0.129.0-bin
/nix/store/h0anwpwr87z5gavrckn1qw7wcz616vzw-gitlab-11.5.0
/nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin
/nix/store/jj34q9wf8h3kz79vxk5m2wdiggj9il3c-gitlab-shell-8.4.1
/nix/store/28g0fi3774ni58b8973brmqk2vbw2y7c-gitlab-workhorse-7.1.0
```
