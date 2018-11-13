From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use closureInfo for building system tarballs and Docker container
Date: Tue, 13 Nov 2018 07:50:42 +0000
Message-ID: <49855.c438169196@nixpkgs.nixlore.dev>
In-Reply-To: <49855@nixpkgs.nixlore.dev>
References: <49855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49855#issuecomment-438169196
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dingxiangfei2009 It seems there are some changes that are not related to the commit message (the Docker FS layout for instance). This makes your commit harder to review.
- How could I test this changes? 
- I also wonder how you use this Docker profile:/
- Did you check the cd-dvd build is still working?
