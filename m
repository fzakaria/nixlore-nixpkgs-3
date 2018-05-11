From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Fri, 11 May 2018 11:48:53 +0000
Message-ID: <40186.c388341345@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-388341345
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar fwiw, that error message can be a little misleading, if you didn't know: Everything in the environment is counted _as well_ as the command line arguments. If the content of the variables was just stuck in response files but the variables themselves never cleared, they still count towards the limit.
