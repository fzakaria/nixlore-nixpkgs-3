From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py3buddy: cleanup
Date: Sun, 27 Oct 2019 15:58:40 +0000
Message-ID: <72106.c546707957@nixpkgs.nixlore.dev>
In-Reply-To: <72106@nixpkgs.nixlore.dev>
References: <72106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72106#issuecomment-546707957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also apply the function `toPythonModule` to it. That way it can be used in `python.withPackages`.
