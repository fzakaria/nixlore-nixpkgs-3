From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: are (mostly) broken
Date: Thu, 25 Dec 2014 11:30:24 +0000
Message-ID: <5450.c68100232@nixpkgs.nixlore.dev>
In-Reply-To: <5450@nixpkgs.nixlore.dev>
References: <5450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5450#issuecomment-68100232
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i analyzed solution from @svanderburg and as far as i can see it can be done simpler, but still thanks for providing all the solutions. I will try to fix current buildNodePackage, with these changes https://github.com/NixOS/nixpkgs/pull/4922 and all the great stuff @svanderburg has done.
