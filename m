From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity-0.6.25 doesn't compile
Date: Mon, 30 Mar 2015 02:12:57 +0000
Message-ID: <7076.c87513956@nixpkgs.nixlore.dev>
In-Reply-To: <7076@nixpkgs.nixlore.dev>
References: <7076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7076#issuecomment-87513956
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build used to work fine in 230182f. Not sure what broke it. I tried `git bisect`, but the result I got isn't helpful because it points to a dependency of the package being broken.
