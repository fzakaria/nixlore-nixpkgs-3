From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Wed, 06 Feb 2019 16:07:21 +0000
Message-ID: <53834.c461080213@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-461080213
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure I understand your proposal here. #54115 is temporary for the new `fetch-rebar-deps`, and you want to eventually have a foo2nix tool that will read the rebar.lock file and generate a nix file for the build, correct?
