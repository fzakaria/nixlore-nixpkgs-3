From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Declarative wrappers
Date: Sat, 29 Dec 2018 22:01:34 +0000
Message-ID: <53046.c450523208@nixpkgs.nixlore.dev>
In-Reply-To: <53046@nixpkgs.nixlore.dev>
References: <53046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53046#issuecomment-450523208
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code written here to manage merging and other such logic seems entirely redundant when `evalModules` already exists. I worry that this is vastly overengineered.

That said, I do like the idea of doing more in Nix and less in bash :)
