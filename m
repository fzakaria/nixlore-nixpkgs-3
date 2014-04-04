From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: properly handle filenames with spaces in patchShebangs (stdenv)
Date: Fri, 04 Apr 2014 21:11:57 +0000
Message-ID: <274.c39611973@nixpkgs.nixlore.dev>
In-Reply-To: <274@nixpkgs.nixlore.dev>
References: <274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274#issuecomment-39611973
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe patchShebangs is safe now; all variables are quoted (that should be).
