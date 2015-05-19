From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Tue, 19 May 2015 14:11:39 +0000
Message-ID: <6580.c103513179@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-103513179
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue I'm still running into with the bundix approach is that it seems like it is not possible to install more than one bundix-created ruby package into an environment, because the Gemfile/Gemfile.lock files from the two of them conflict.

Interesting, I thought the `out` drvPath was the only thing to be linked in user environments... I'll have to an alternative way of handling this, but I don't have a solution in mind just yet...
