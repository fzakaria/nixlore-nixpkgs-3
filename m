From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv 3.1.0: add patch fixing python use of FlannBasedMatcher.add
Date: Sun, 11 Dec 2016 21:37:09 +0000
Message-ID: <21086.c266309889@nixpkgs.nixlore.dev>
In-Reply-To: <21086@nixpkgs.nixlore.dev>
References: <21086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21086#issuecomment-266309889
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle, was there no existing commit straight from the OpenCV repository that would fix this issue? For example, the previous fixes for CUDA 8 were able to be added just by referencing two commits in the OpenCV repo.
Just don't want to have patch files lying around if we can use a straight commit from the OpenCV repo instead: it's a bit easier to maintain.
