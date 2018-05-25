From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Fri, 25 May 2018 03:27:21 +0000
Message-ID: <41028.c391930617@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-391930617
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about a mapping of components to other component dependencies so that the parse script can generate the correct entry?

I don't know if there are others than the matrix component but it wouldn't be too far fetched to assume that this was the case.

So ```notify.matrix``` gets written out to the components file with the dependencies of ```matrix```.
