From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ordereddict: do not restrict to python2.6
Date: Mon, 25 Apr 2016 17:22:54 +0000
Message-ID: <14984.c214449085@nixpkgs.nixlore.dev>
In-Reply-To: <14984@nixpkgs.nixlore.dev>
References: <14984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14984#issuecomment-214449085
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel that it's the responsibility of packages that are using this library to not use it in a way that's going to cause problems with newer python versions (they might not use it at all). In either case, there doesn't seem to be a need to disable this for python versions other than 2.6, when the library builds fine.
