From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updates to awscli, botocore, boto3
Date: Wed, 08 Jan 2020 13:02:17 +0000
Message-ID: <77254.c572037720@nixpkgs.nixlore.dev>
In-Reply-To: <77254@nixpkgs.nixlore.dev>
References: <77254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77254#issuecomment-572037720
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow oO
And there is no moto update.
Not sure what to do about this, so I am going to leave this PR here for now :)

FWIW, this was my environment: 
```
λ nix-shell -p cookiecutter -p terraform_0_12 -p kubectl -p kubernetes-helm -p aws-iam-authenticator
```

I terraformed something which worked until `aws eks update-kubeconfig` was called.
