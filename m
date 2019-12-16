From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Mon, 16 Dec 2019 17:22:05 +0000
Message-ID: <72828.c566158049@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-566158049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comments were in response to:

>We should have automatic CI on them. Don't we have that already?

It's very possible right now to have a PR which affects networking to be merged without the tests being ran. 

From my point of view, running the networking tests before a release falls more into the category of CD (continuous delivery); as the CI part is done as the code already been merged, and now you have to git bisect to see which change broke the related test.
