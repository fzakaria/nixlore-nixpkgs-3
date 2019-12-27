From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: log multiple nix channels, fix nix path.
Date: Fri, 27 Dec 2019 21:58:05 +0000
Message-ID: <76585.c569353001@nixpkgs.nixlore.dev>
In-Reply-To: <76585@nixpkgs.nixlore.dev>
References: <76585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76585#issuecomment-569353001
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built an AMI from this, spun up an EC2 instance with userdata as such:

```
### channel1
### channel2
{
  foo = bar;
}
```

And it works as expected.
