From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Wed, 25 Apr 2018 13:20:18 +0000
Message-ID: <39482.c384283658@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-384283658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, putting together this package I'm pretty sure there are things in it that can be done better.
If you know any ways to improve it and make it "safer", please do tell.

If there's a way to include cmake in the buildinputs without it autofiring cmake, I'd like to know so that I can add an option to compile the WASM (optional) client, that uses emscripten.

I also can't do the `checkPhase` because the tests require a postgresql connection and temporary database, in which I don't have the permissions. Is there a way to be able to do the tests?
