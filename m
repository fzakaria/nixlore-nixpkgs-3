From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Wed, 27 Mar 2019 18:41:02 +0000
Message-ID: <54443.c477298092@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-477298092
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl That sounds _great_! Thank you so much for helping me out. My thinking is that the `.nix` generation step happening as a hook or a CI step makes sense. That way there will be no merge conflicts and reviewers only have to review a dozen lines instead of thousands.

I will remove the generate `.nix` file for now since I think that's what you're suggesting. Let me know if I can do anything else to help!
