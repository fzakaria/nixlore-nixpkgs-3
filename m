From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Mon, 29 Apr 2019 17:51:16 +0000
Message-ID: <60423.c487678630@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-487678630
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a source build, so it does the same thing as `vscode`. Would be nice to deduplicate this with the original as much as possible.

cc @eadwu 

> Should the target branch be staging?

Definitely no. There is no mass rebuild here, so this goes to master.
