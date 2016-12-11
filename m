From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv 3.1.0: add patch fixing python use of FlannBasedMatcher.add
Date: Sun, 11 Dec 2016 23:04:18 +0000
Message-ID: <21086.c266315348@nixpkgs.nixlore.dev>
In-Reply-To: <21086@nixpkgs.nixlore.dev>
References: <21086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21086#issuecomment-266315348
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I just don't want patch files lying around in the directory, as I don't know the intricacies of the files or the effect they have on the source code.
If it's commit 05cfe28612fd8dc8fb0ccb876df945c7b435dd26 from the OpenCV repo , we should add that to the patches array.
Also, this would still not build if GitHub went down, as we pull two patches from GitHub as well as this patch.
