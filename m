From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update imapsync to 1.678
Date: Sat, 26 Mar 2016 17:43:09 +0000
Message-ID: <14209.c201904720@nixpkgs.nixlore.dev>
In-Reply-To: <14209@nixpkgs.nixlore.dev>
References: <14209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14209#issuecomment-201904720
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robinbb while it does make some sense to bundle addition of dependencies with an update, adding a package is considered logically distinct from updating a package. I find it very helpful to be able to easily scan the commit log to find where a package is added. Bundling adds just a bit more friction to that process and so should be avoided.
