From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Tue, 30 May 2017 15:05:53 +0000
Message-ID: <26201.c304908129@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#issuecomment-304908129
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I saw the method used in this PR for packages provided as binary, and it's pretty much the only way to make those work. 

For a package that is built by nix, I'm not sure what makes more sense.

The question is, which one is better for a built package? I think uniformity of implementation is the better choice, but I'm not familiar with enough packages where such a step is necessary to be able to say what that means.
