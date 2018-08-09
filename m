From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentimestamps-client: fix build
Date: Thu, 09 Aug 2018 21:48:53 +0000
Message-ID: <44844.c411908636@nixpkgs.nixlore.dev>
In-Reply-To: <44844@nixpkgs.nixlore.dev>
References: <44844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44844#issuecomment-411908636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44844&attempt_id=43f9ca59-cfab-4444-be35-3cbb19ba2e61)

Attempted: opentimestamps-client

Partial log (click to expand)
```
reading manifest file 'opentimestamps_client.egg-info/SOURCES.txt'
writing manifest file 'opentimestamps_client.egg-info/SOURCES.txt'
running build_ext
test_hash_signed_commit (otsclient.tests.test_git.TestGit) ... ok

----------------------------------------------------------------------
Ran 1 test in 0.206s

OK
/nix/store/rz6nrbpcxidqxwsz41cy8c9b1zaacvq5-opentimestamps-client-0.6.0
```
