From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update aws python packages: botocore, boto3, awscli, moto
Date: Thu, 15 Aug 2019 10:47:09 +0000
Message-ID: <66465.c521599984@nixpkgs.nixlore.dev>
In-Reply-To: <66465@nixpkgs.nixlore.dev>
References: <66465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66465#issuecomment-521599984
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most of the failures in the above are caused by moto failing. I've reported the moto issue upstream as https://github.com/spulec/moto/issues/2371.

*Update*: the moto issue is already fixed in master, but not in any released version. It should appear in version 1.3.14.
