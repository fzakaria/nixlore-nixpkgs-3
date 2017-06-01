From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pywinrm: 0.1.1 -> 0.2.2
Date: Thu, 01 Jun 2017 21:48:21 +0000
Message-ID: <26161.c305630477@nixpkgs.nixlore.dev>
In-Reply-To: <26161@nixpkgs.nixlore.dev>
References: <26161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26161#issuecomment-305630477
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh were you wanting any other changes here? Everything is working properly for me when using it locally.

I don't have any real experience with the Kerberos ecosystem, and I did try to trigger the runtime error with the old pywinrm package version (which is why it got labeled as broken) by following the basic instructions laid out in https://github.com/diyan/pywinrm/issues/21, but couldn't reproduce the problem. If you want, I can try to add back in the kerberos support as an optional install and package up the new `requests-kerberos` dependency, but again, I'm not confident that I can test it properly to know if it's working.
