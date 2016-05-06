From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: support installing wheels
Date: Fri, 06 May 2016 16:41:00 +0000
Message-ID: <15010.c217493741@nixpkgs.nixlore.dev>
In-Reply-To: <15010@nixpkgs.nixlore.dev>
References: <15010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15010#issuecomment-217493741
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 's branch is https://github.com/zimbatm/nixpkgs/commits/python-wheels
I'm glad you've improved it even further. 

What do you think about detecting the format and choosing wheel/setuptools based on that? I like that approach although, thinking a bit further about when we would like to have e.g. generated lists of sources/hashes, it would be nice to be able to choose what to pick - wheel or setuptools source.
