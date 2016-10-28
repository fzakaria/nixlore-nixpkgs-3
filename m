From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Fri, 28 Oct 2016 12:41:35 +0000
Message-ID: <19582.c256910379@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256910379
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @copumpkin. I am still mulling over what you said but I think you might be right, I approached the problem the wrong way around. First I need to build the tool that helps with the packages upgrades, I am just unsure on how to parse the nix expression to do in-place transformation of the AST tree right now (without messing with the formatting and comments).
