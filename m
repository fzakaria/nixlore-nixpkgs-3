From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: update cookiecutter version to 1.7.0 since 1.6.0 doesn't exists anymore
Date: Wed, 25 Mar 2020 15:07:48 +0000
Message-ID: <83308.c603894174@nixpkgs.nixlore.dev>
In-Reply-To: <83308@nixpkgs.nixlore.dev>
References: <83308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83308#issuecomment-603894174
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `aws-sam-cli` [still depends on cookiecutter v1.6](https://github.com/awslabs/aws-sam-cli/blob/7af12de05670b06ed8d6bd0cc851e64bbbd01812/requirements/base.txt#L7).
