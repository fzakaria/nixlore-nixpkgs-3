From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilix: 1.9.0 -> 1.9.3
Date: Fri, 10 May 2019 22:03:34 +0000
Message-ID: <61222.c491443085@nixpkgs.nixlore.dev>
In-Reply-To: <61222@nixpkgs.nixlore.dev>
References: <61222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61222#issuecomment-491443085
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this problem was introduced with https://github.com/NixOS/nixpkgs/pull/56744.
For now you can try to just disable the checkPhase to get the build working, but I am not sure if everything will work because to me that seems to be a problem with exceptions and if there is a general problem with those, there will be bigger trouble down the road I guess.

I am not having time to look into this for the next one or two weeks.
