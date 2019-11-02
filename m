From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 02 Nov 2019 20:29:48 +0000
Message-ID: <67664.c549078401@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-549078401
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil is there any issue with allowing authentication from either a password file or local socket authentication? If not, I would suggest a very small wiki document explaining such an unusual problem and the solution, with a snippet that can be pasted into `configuration.nix`, might be better than complicating the module with all sorts of code. Maybe an explanation stating under the scenario you described simply using `passwordFile` is the better option, deployed over multiple nodes.

If I have missed something simple I'm sorry, it has been a while and the conversation we had around this PR is a bit foggy in my mind.
