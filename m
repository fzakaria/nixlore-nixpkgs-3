From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New NixOS services not starting until a second switch in EC2 image
Date: Fri, 24 Feb 2017 08:35:36 +0000
Message-ID: <23121.c282235036@nixpkgs.nixlore.dev>
In-Reply-To: <23121@nixpkgs.nixlore.dev>
References: <23121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23121#issuecomment-282235036
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have no clue why, but reverting https://github.com/NixOS/nixpkgs/pull/22869 fixes this for me. I'll look at it some more tomorrow but would appreciate any suggestions anyone might have.
