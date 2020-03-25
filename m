From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Wed, 25 Mar 2020 07:34:09 +0000
Message-ID: <83321.r380906331@nixpkgs.nixlore.dev>
In-Reply-To: <83321@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#pullrequestreview-380906331
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good idea but want the bash code that's now in the `postFixup` somewhere else. 

My idea is that the various wrapper scripts write to this `make-wrapper-args` file, until we have declarative wrappers. The consumer of that file should maybe be able to choose what parts to take based on an identifier, though I think we can do without. Let's wait for more feedback.
