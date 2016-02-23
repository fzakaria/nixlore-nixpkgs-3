From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE.md - get more information
Date: Tue, 23 Feb 2016 12:12:08 +0000
Message-ID: <13383.c187675938@nixpkgs.nixlore.dev>
In-Reply-To: <13383@nixpkgs.nixlore.dev>
References: <13383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13383#issuecomment-187675938
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, fixed it all. I'm quite happy of the result for a first round. Do I get an Ack ?

I bet we're going to have issues with users running the nix-instantiate as a user instead of root or reversely. Ultimately I would like to add a `nix-something` command that collects all that info but I'm afraid of C++ and don't want to add more perl to the nix package. But one thing at a time.
