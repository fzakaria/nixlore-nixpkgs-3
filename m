From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clblas and libgpuarray on darwin
Date: Tue, 17 Apr 2018 02:59:59 +0000
Message-ID: <38971.c381817976@nixpkgs.nixlore.dev>
In-Reply-To: <38971@nixpkgs.nixlore.dev>
References: <38971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38971#issuecomment-381817976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38971&attempt_id=54338c6c-b0fd-4db8-8b65-78b5d624cd6e)

Attempted: python3Packages.Theano, python2Packages.Theano, python27Packages.libgpuarray, python3Packages.libgpuarray, clblas

Partial log (click to expand)
```
/nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1
/nix/store/jygnxkykpy37dk1vs22wyx0bfk3f2zva-python2.7-Theano-1.0.1
/nix/store/32qadyyrp9r4cm4hwz0zpgdp61ah70ff-python2.7-libgpuarray-0.7.5
/nix/store/l464agyffh5qq2pr1jw92h2fdsx6qc9x-python3.6-libgpuarray-0.7.5
/nix/store/qagkks3v46fha3x0jm198ws359jg6ym5-clblas-2.12
```
