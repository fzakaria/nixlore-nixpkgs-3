From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pms: init at 0.42
Date: Thu, 09 Jan 2020 21:33:59 +0000
Message-ID: <76188.c572766707@nixpkgs.nixlore.dev>
In-Reply-To: <76188@nixpkgs.nixlore.dev>
References: <76188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76188#issuecomment-572766707
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using 0.42, then it will not work, because that is not even a Go project. It's seems that tagged commit is from 2010, so not sure we should merge that in the first place.

What I would suggest is to use `master` directly and follow the steps in https://github.com/NixOS/nixpkgs/pull/76188#issuecomment-571134806. AFAIK the naming convention for such cases is to name the package `X-unstable`, i.e. `pms-unstable` in this case.
