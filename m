From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] serverlessrepo: init at 0.1.6
Date: Wed, 02 Jan 2019 07:30:20 +0000
Message-ID: <53095.c450800401@nixpkgs.nixlore.dev>
In-Reply-To: <53095@nixpkgs.nixlore.dev>
References: <53095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53095#issuecomment-450800401
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to leverage the `disabled` parameter of `buildPythonPackage` to disable this for particular python interpreter versions. Based off of the condition [here](https://github.com/awslabs/aws-serverlessrepo-python/blob/6aa308842e0968e8afca2753c38c6b8266acbc32/setup.py#L48).
