From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.14.2 -> 0.16.1
Date: Fri, 24 May 2019 20:30:31 +0000
Message-ID: <62011.c495779326@nixpkgs.nixlore.dev>
In-Reply-To: <62011@nixpkgs.nixlore.dev>
References: <62011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62011#issuecomment-495779326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `aws-sam-cli` from your branch fails with the following error on my machine:

```
Collecting aws-sam-translator==1.10.0 (from aws-sam-cli==0.16.1)
  Could not find a version that satisfies the requirement aws-sam-translator==1.10.0 (from aws-sam-cli==0.16.1) (from versions: )
No matching distribution found for aws-sam-translator==1.10.0 (from aws-sam-cli==0.16.1)
builder for '/nix/store/hi4v4y7a2sl24fsf824c9xicazdq9b2h-aws-sam-cli-0.16.1.drv' failed with exit code 1
error: build of '/nix/store/hi4v4y7a2sl24fsf824c9xicazdq9b2h-aws-sam-cli-0.16.1.drv' on 'ssh://builder' failed: builder for '/nix/store/hi4v4y7a2sl24fsf824c9xicazdq9b2h-aws-sam-cli-0.16.1.drv' failed with exit code 1
```
