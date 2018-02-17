From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 18:04:37 +0000
Message-ID: <35063.c366459756@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-366459756
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't clear: that collision is not addressed by this PR, which in effect just adds a new executable to the package's output. 

(e: I mistakenly thought at first that it fixed another problem.)

I hope that building from the full source will help me create and maintain a private patched yarn package, but to be honest I'm having trouble making that work at the moment.
