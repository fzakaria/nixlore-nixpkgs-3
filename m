From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior: Fix bash completion
Date: Sun, 21 Jan 2018 12:04:25 +0000
Message-ID: <33717.c359243351@nixpkgs.nixlore.dev>
In-Reply-To: <33717@nixpkgs.nixlore.dev>
References: <33717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33717#issuecomment-359243351
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the necessary magics to check? With or without this PR, `nix-shell -p taskwarrior` does not appear to provide bash completions to the task command. Do I need to do something else as well?
