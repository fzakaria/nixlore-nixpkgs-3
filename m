From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Thu, 12 Apr 2018 10:59:24 +0000
Message-ID: <38787.c380764903@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-380764903
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason for packaging this?

Yes, it is a dependency of the sage notebook.

> If the tests fail, maybe the whole package is incompatible with newer flask versions?

The sage notebook tests pass with it, so I don't think thats the case.

> I don't think we should package flask packages in Nixpkgs. None of our software needs it, and it typically is a pain to maintain because of dependency incompatibilities.

There are already some flask packages and I'm packaging sagenb, which does depend on it.

> Also, if you have multiple packages that relate to each other that you want to get in, then please open a single PR with multiple commits. Often that works better.

I'll keep that in mind for the future.
