From: "tindzk" <tindzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Mon, 05 Dec 2016 10:09:24 +0000
Message-ID: <20794.c264814500@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-264814500
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The previous version of the CUDA package was also a release candidate which lead me believe that RCs are fine. Should we wait until the final version has been released? Which two functions do you refer to? I agree that Python 2.7 support would be desirable.

@jyp It seems to me that `_pywrap_tensorflow.so` is corrupt. Is it a broken symlink?
