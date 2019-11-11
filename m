From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: fix incompatible dependency of python-circus
Date: Mon, 11 Nov 2019 09:44:19 +0000
Message-ID: <73199.c552368529@nixpkgs.nixlore.dev>
In-Reply-To: <73199@nixpkgs.nixlore.dev>
References: <73199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73199#issuecomment-552368529
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the upstream is not willing to introduce tornado 5 compatibility... ( https://github.com/circus-tent/circus/issues/1064 )
As it is an application, moving it out of python packages set should be the way to go.
Thanks!
