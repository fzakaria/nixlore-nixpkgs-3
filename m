From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentimestamps: 0.2.1 -> 0.3.0, opentimestamps-client: 0.5.1 -> 0.6.0
Date: Fri, 27 Apr 2018 20:58:44 +0000
Message-ID: <39599.c385092494@nixpkgs.nixlore.dev>
In-Reply-To: <39599@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599#issuecomment-385092494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39599&attempt_id=73c6b3d9-4f54-4422-8d52-4385cb210ec2)

Attempted: python3.pkgs.opentimestamps, opentimestamps-client

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.opentimestamps

Partial log (click to expand)
```
writing manifest file 'opentimestamps_client.egg-info/SOURCES.txt'
running build_ext
test_hash_signed_commit (otsclient.tests.test_git.TestGit) ... ok

----------------------------------------------------------------------
Ran 1 test in 0.122s

OK
/nix/store/rr1sbmvmwjhb052skb7yi6g1w03gwpj5-python3.6-opentimestamps-0.3.0
/nix/store/ssdmh2shdd1g2ca6s8jhvymasz41kbzf-opentimestamps-client-0.6.0
```
