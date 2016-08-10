From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven can't be used directly
Date: Wed, 10 Aug 2016 01:52:54 +0000
Message-ID: <17603.c238744784@nixpkgs.nixlore.dev>
In-Reply-To: <17603@nixpkgs.nixlore.dev>
References: <17603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17603#issuecomment-238744784
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly offtopic, I am not sure how much luck you are going to have using Maven like this.
When building a nix expression you generally do not have network access available.
Unless you are building something that only required the JDK, there will be more work for you to do :D
