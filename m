From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi can result in 404 CURL errors
Date: Wed, 18 Jul 2018 07:58:12 +0000
Message-ID: <43721.c405844227@nixpkgs.nixlore.dev>
In-Reply-To: <43721@nixpkgs.nixlore.dev>
References: <43721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43721#issuecomment-405844227
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPI does not enforce normalized names for the download files so there is not anything we can do here aside from using the filename as `pname`.
pypa/conveyor#12
