From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Tue, 03 Mar 2020 01:59:54 +0000
Message-ID: <81482.c593726511@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-593726511
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `include = "tests"` documentation does seem likely to lead to conflicts.
