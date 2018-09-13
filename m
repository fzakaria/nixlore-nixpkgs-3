From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: init at 5.6.0
Date: Thu, 13 Sep 2018 20:01:25 +0000
Message-ID: <46619.c421134274@nixpkgs.nixlore.dev>
In-Reply-To: <46619@nixpkgs.nixlore.dev>
References: <46619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46619#issuecomment-421134274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46619&attempt_id=2e9fe110-c901-422f-978d-80d488c2493b)

Attempted: papi

Partial log (click to expand)
```
shrinking /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/bin/papi_command_line
shrinking /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/bin/papi_event_chooser
shrinking /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/bin/papi_clockres
shrinking /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/bin/papi_multiplex_cost
gzipping man pages under /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/lib  /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0/bin
patching script interpreter paths in /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0
checking for references to /build in /nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0...
/nix/store/4g78xv4hhcszxfikyis6xwy79pq4g26y-papi-5.6.0
```
