From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-sam-translator: init at 1.5.4
Date: Thu, 07 Jun 2018 15:01:42 +0000
Message-ID: <41474.c395453174@nixpkgs.nixlore.dev>
In-Reply-To: <41474@nixpkgs.nixlore.dev>
References: <41474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41474#issuecomment-395453174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41474&attempt_id=570912cf-118f-4311-a2fb-e1218a4ed9b3)

Attempted: python2.pkgs.aws-sam-translator, python3.pkgs.aws-sam-translator

Partial log (click to expand)
```
removing build/bdist.linux-x86_64/wheel
installing
/build/aws-sam-translator-1.5.4/dist /build/aws-sam-translator-1.5.4
Processing ./aws_sam_translator-1.5.4-py3-none-any.whl
Requirement already satisfied: boto3~=1.5 in /nix/store/842ckc8qqrm7fx90wywncc5cdmb1m7an-python3.6-boto3-1.7.9/lib/python3.6/site-packages (from aws-sam-translator==1.5.4) (1.7.9)
Collecting enum34~=1.1 (from aws-sam-translator==1.5.4)
  Could not find a version that satisfies the requirement enum34~=1.1 (from aws-sam-translator==1.5.4) (from versions: )
No matching distribution found for enum34~=1.1 (from aws-sam-translator==1.5.4)
builder for '/nix/store/ys3qdlc5vj2xzhvfig08b3z4x3rhcflq-python3.6-aws-sam-translator-1.5.4.drv' failed with exit code 1
error: build of '/nix/store/ys3qdlc5vj2xzhvfig08b3z4x3rhcflq-python3.6-aws-sam-translator-1.5.4.drv' failed
```
