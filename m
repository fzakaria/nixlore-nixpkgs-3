From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RStudio: Optionally allow packages from custom R environment
Date: Wed, 05 Apr 2017 12:18:41 +0000
Message-ID: <22219.c291843657@nixpkgs.nixlore.dev>
In-Reply-To: <22219@nixpkgs.nixlore.dev>
References: <22219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22219#issuecomment-291843657
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have the same issue. I have been looking at using something more like how the `R` and `rWrapper` packages work. Since only an R startup file changes when the associated packages to RStudio change, it might make more sense to write this as a separate wrapper.
