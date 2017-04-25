From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 12:49:28 +0000
Message-ID: <25057.c297019250@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-297019250
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OMG! THAT WORKS!

I did not see that coming as I assumed from reading the code that hasFastConnection would actualy not gzip the arguments and I saw some overrides with comments like `# HACK` force setting this to false somewhere in the Nixops repo
