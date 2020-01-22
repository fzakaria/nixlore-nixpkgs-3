From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 22 Jan 2020 20:09:25 +0000
Message-ID: <76653.c577363525@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-577363525
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the ability to *compile and run* "hello world" is really important for users new to Agda.  This is how ~all other programming languages introduce themselves, & it's a standard check to see if you've got your development environment set up correctly.  For this use case, providing any one backend is sufficient, and ghc seems preferable over javascript because Agda already needs ghc so there's no extra installation requirement.
