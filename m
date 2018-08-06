From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asana: 0.7.0 -> 0.7.1
Date: Mon, 06 Aug 2018 20:22:25 +0000
Message-ID: <44561.c410841076@nixpkgs.nixlore.dev>
In-Reply-To: <44561@nixpkgs.nixlore.dev>
References: <44561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44561#issuecomment-410841076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44561&attempt_id=d673610e-41ea-42c3-aab7-f49ed270c053)

Attempted: python2.pkgs.asana, python3.pkgs.asana

Partial log (click to expand)
```
tests/test_client_tasks.py ...................                           [ 85%]
tests/test_client_teams.py .                                             [ 86%]
tests/test_client_users.py ....                                          [ 90%]
tests/test_client_webhooks.py ....                                       [ 94%]
tests/test_client_workspaces.py ...                                      [ 97%]
tests/test_errors.py ..                                                  [100%]

===================== 94 passed, 3 skipped in 5.10 seconds =====================
/nix/store/gbhnkq27hkvy7qv17wz3mf4msgwvnrjj-python2.7-asana-0.7.1
/nix/store/1ddyypp4fcqjpq10hwnzky0npkrv9bbz-python3.6-asana-0.7.1
```
