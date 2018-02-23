From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Refactor to generic builder
Date: Fri, 23 Feb 2018 07:54:53 +0000
Message-ID: <35381.c367936086@nixpkgs.nixlore.dev>
In-Reply-To: <35381@nixpkgs.nixlore.dev>
References: <35381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35381#issuecomment-367936086
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm. I am not sure if those generic approaches are very useful when building different versions of compilers. It is not very common, that you change something in a compiler expression after it has been added to nixpkgs. Sometimes abstraction is cool if you can change something in a central place, but it can be also make things harder to read. Or like the Rob Pike say: A little copying is better then a little dependency [quote](https://www.youtube.com/watch?v=PAAkCSZUG1c&t=9m28s)
What is your experience from updating the llvm infrastructure in nixpkgs? @dtzWill
