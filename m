From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2018-03-10 -> 2018-06-12
Date: Mon, 11 Jun 2018 13:44:39 +0000
Message-ID: <41818.c396248109@nixpkgs.nixlore.dev>
In-Reply-To: <41818@nixpkgs.nixlore.dev>
References: <41818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41818#issuecomment-396248109
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Difficult to tell from the log which dependency failed. There's a hash mismatch in the ~~`cmake`~~ build:
```
fixed-output derivation produced path '/nix/store/sylxhlnpa4rzqm2hgz8mdxqq1d19sklh-source' with sha256 hash '1g1wp4w90ag81vrl2l8dxdgn03pqs1ng0ksawiq0imqgda8zry64' instead of the expected hash '1yn5hj5hjnpb5fkzzlyawg62a96fbfvha49305s22dcp95riqvf0'
```
Edit: the hash mismatch is not part of the cmake build, I got confused by the parallel build logs...
