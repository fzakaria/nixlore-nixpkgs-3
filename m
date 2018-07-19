From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi can result in 404 CURL errors
Date: Thu, 19 Jul 2018 07:02:01 +0000
Message-ID: <43721.c406175620@nixpkgs.nixlore.dev>
In-Reply-To: <43721@nixpkgs.nixlore.dev>
References: <43721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43721#issuecomment-406175620
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`name` is deprecated. One should pass `pname` and `version` separately.
