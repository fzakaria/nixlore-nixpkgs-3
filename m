From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Fri, 18 May 2018 21:21:52 +0000
Message-ID: <39743.c390335780@nixpkgs.nixlore.dev>
In-Reply-To: <39743@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#issuecomment-390335780
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or relatedly, can we 
1. merge master into staging
2. base PR off master
3. merge PR into staging?

I have some follow-up work I want to do that that will be much harder to do if I have to wade through staging's conflicting versions. Vs with that plan I can base my PR off this PR (instead of its merge commit or a descendant of that) effectively working from master + this.
