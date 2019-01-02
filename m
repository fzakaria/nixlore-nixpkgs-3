From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lambda-builders: init at 0.0.5
Date: Wed, 02 Jan 2019 07:32:07 +0000
Message-ID: <53097.c450800607@nixpkgs.nixlore.dev>
In-Reply-To: <53097@nixpkgs.nixlore.dev>
References: <53097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53097#issuecomment-450800607
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to leverage the `disabled` parameter of `buildPythonPackage` to disable this for particular python interpreter versions. Based off of the condition [here](https://github.com/awslabs/aws-lambda-builders/blob/b811288dae4598abede2c1daa54cdfd3c5865301/setup.py#L49)
