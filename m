From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built-in cross compile not working for non-simple cases
Date: Sat, 15 Dec 2018 20:30:29 +0000
Message-ID: <52260.c447595829@nixpkgs.nixlore.dev>
In-Reply-To: <52260@nixpkgs.nixlore.dev>
References: <52260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52260#issuecomment-447595829
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am more surprised that this would work out of the box at all. You should have to provide the system headers. Does the prebuilt go ship with all of them?
