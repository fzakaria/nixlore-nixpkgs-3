From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Wed, 30 Oct 2019 20:29:57 +0000
Message-ID: <71578.c548098815@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-548098815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could probably do an overlay with the older bazel version, and then I assume tensorflow would build just fine
