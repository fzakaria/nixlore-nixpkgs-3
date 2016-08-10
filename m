From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackpages.tensorflow: 0.8.0 -> 0.9.0
Date: Wed, 10 Aug 2016 13:55:49 +0000
Message-ID: <17375.c238874028@nixpkgs.nixlore.dev>
In-Reply-To: <17375@nixpkgs.nixlore.dev>
References: <17375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17375#issuecomment-238874028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm tensorflow requires this version. @houqp , have you tried modifying `setup.py` to remove the dependency on this exact version so it would use the release instead?
