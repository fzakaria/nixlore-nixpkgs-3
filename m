From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Mon, 21 Oct 2019 21:13:13 +0000
Message-ID: <71578.c544710283@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-544710283
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisect'd it to https://github.com/NixOS/nixpkgs/commit/7e5b2e74b7ee31e26fb3ced45ef74758d682505a
