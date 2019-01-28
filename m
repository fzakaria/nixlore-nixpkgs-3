From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding the sed replacement sd, written in rust
Date: Mon, 28 Jan 2019 06:46:43 +0000
Message-ID: <54761.c458015535@nixpkgs.nixlore.dev>
In-Reply-To: <54761@nixpkgs.nixlore.dev>
References: <54761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54761#issuecomment-458015535
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without actually looking at the code, you would need to put the file in it's own directory and not just as `default.nix` in the misc directory. I haven't made up my mind if misc is the right place, but it probably is. But at least it needs to be in a directory named `sd` in there.

Secondly you need to add a line to the `all-packages.nix` to reference the derivation.

And thirdly you should amend your commit and push it with a message like: `sd: init at 0.4.3` to follow the contributing guidelines for commit messages.
