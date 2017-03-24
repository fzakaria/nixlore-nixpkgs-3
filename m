From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Fri, 24 Mar 2017 18:04:12 +0000
Message-ID: <24237.c289101171@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-289101171
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found AE.fraemwork in the 10.9 SDK, buried within CoreServices. Is there
a reason why it isn't being seen?
`/nix/store/ydbyzk39rcvywdmb67d2vcv0cnl8ab1c-MacOS_SDK-10.9/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/AE.framework`
