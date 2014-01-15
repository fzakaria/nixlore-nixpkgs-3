From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add CERN's 'root' Application Framework
Date: Wed, 15 Jan 2014 22:05:47 +0000
Message-ID: <1520.c32420467@nixpkgs.nixlore.dev>
In-Reply-To: <1520@nixpkgs.nixlore.dev>
References: <1520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1520#issuecomment-32420467
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"cmake.patch: don't use rpath during build." is a misleading patch subject when what your're doing is adding a new package. Please change it to something like "root: new package" or "add the 'root' package", with optionally a separate paragraph with a short description of what the package is/does.

And please add meta.homepage.
