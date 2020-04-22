From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Wed, 22 Apr 2020 20:13:32 +0000
Message-ID: <66366.c618014518@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-618014518
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Did you miss my comment that [`venv` also fails with `python3.withPackages`](https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-575018090)?

(Also, when we’re trying to get some complicated third-party script to work on NixOS, sometimes we don’t have the luxury of choosing which modules it tries to use, no matter how Wrong its choices are.)
