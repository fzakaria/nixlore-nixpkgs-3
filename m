From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Fix naming conflict between Node and io.js packages
Date: Mon, 23 Feb 2015 10:44:22 +0000
Message-ID: <6531.c75521144@nixpkgs.nixlore.dev>
In-Reply-To: <6531@nixpkgs.nixlore.dev>
References: <6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6531#issuecomment-75521144
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the bin prefix of nodejs breaks backward compatibility with nix-env, doable but not that necessary for now.
