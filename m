From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.16.6 -> 0.17.2
Date: Sat, 10 Nov 2018 15:10:07 +0000
Message-ID: <50036.c437590430@nixpkgs.nixlore.dev>
In-Reply-To: <50036@nixpkgs.nixlore.dev>
References: <50036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50036#issuecomment-437590430
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi https://github.com/NixOS/nixpkgs/pull/50036#issuecomment-437590116 seems like the same type of failure
```
github.com/terraform-providers/terraform-provider-spotinst/vendor/github.com/posener/complete/cmd/install
# github.com/terraform-providers/terraform-provider-spotinst/vendor/github.com/mitchellh/hashstructure
runtime: failed to create new OS thread (have 6 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
```
