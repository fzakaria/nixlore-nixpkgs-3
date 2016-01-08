From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matplotlib: optionally install tests
Date: Fri, 08 Jan 2016 07:02:16 +0000
Message-ID: <12218.c169912886@nixpkgs.nixlore.dev>
In-Reply-To: <12218@nixpkgs.nixlore.dev>
References: <12218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12218#issuecomment-169912886
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

55-60 MB is a lot, however, I don't think it is a good idea to put this in the specific function of Matplotlib. Instead, I think it would be better if we do this in `buildPythonPackage`, either with an option like you propose, where you can pass `false` or a list of paths, or have a specific phase for this.
