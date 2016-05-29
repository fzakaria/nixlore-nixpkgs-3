From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django: 1.7 -> 1.9
Date: Sun, 29 May 2016 08:05:34 +0000
Message-ID: <15772.c222348168@nixpkgs.nixlore.dev>
In-Reply-To: <15772@nixpkgs.nixlore.dev>
References: <15772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15772#issuecomment-222348168
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lancelotsix travis failed because of broken url on master.

Looking at the builds on Hydra, the packages that fail, are django extensions on Python 3.5. And they fail because of setuptools behaviour regarding testing on Python 3.5, the main reason why many Python 3.5 fail too build.
