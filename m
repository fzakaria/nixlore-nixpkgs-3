From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby gems packaging: the howto seems not to work
Date: Sat, 19 Mar 2016 18:35:46 +0000
Message-ID: <14048.c198763944@nixpkgs.nixlore.dev>
In-Reply-To: <14048@nixpkgs.nixlore.dev>
References: <14048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14048#issuecomment-198763944
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the issue and am working on a fix. I had bundler installed in my user GEM_HOME so didn't notice the problem until now. There are deeper issues that needs fixing so I'm not sure how fast I can produce a proper fix yet. Keep you posted.
