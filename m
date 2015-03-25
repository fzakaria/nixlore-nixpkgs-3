From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: wrap with ffmpeg
Date: Wed, 25 Mar 2015 23:11:01 +0000
Message-ID: <6985.c86249034@nixpkgs.nixlore.dev>
In-Reply-To: <6985@nixpkgs.nixlore.dev>
References: <6985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6985#issuecomment-86249034
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not recommend explicitly using ffmpeg 2.6 unless it is absolutely necessary because at some point in the near future the default will become 2.6 anyways and this might be forgotten in the future as was the case with several packages already when I updated ffmpeg that were explicitly using older builds unnecessarily because of this.
