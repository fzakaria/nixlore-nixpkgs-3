From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 0.78.3 -> 0.78.4
Date: Thu, 30 Aug 2018 08:54:37 +0000
Message-ID: <44895.c417242837@nixpkgs.nixlore.dev>
In-Reply-To: <44895@nixpkgs.nixlore.dev>
References: <44895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44895#issuecomment-417242837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44895&attempt_id=83c8e566-7d18-471a-bf3b-94983c779b48)

Attempted: sshuttle

Partial log (click to expand)
```
sshuttle/tests/client/test_helpers.py ............                       [ 22%]
sshuttle/tests/client/test_methods_nat.py .........                      [ 36%]
sshuttle/tests/client/test_methods_pf.py .............                   [ 56%]
sshuttle/tests/client/test_methods_tproxy.py ..........                  [ 71%]
sshuttle/tests/client/test_options.py ........                           [ 83%]
sshuttle/tests/client/test_sdnotify.py ......                            [ 92%]
sshuttle/tests/server/test_server.py .....                               [100%]

========================== 66 passed in 0.76 seconds ===========================
/nix/store/lhrp5pnlhdjmx8crrfi6z22h9fx7c8w4-sshuttle-0.78.4
```
