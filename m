From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically link OS X applications to ~/Applications
Date: Thu, 23 Jun 2016 14:15:35 +0000
Message-ID: <16455.c228063553@nixpkgs.nixlore.dev>
In-Reply-To: <16455@nixpkgs.nixlore.dev>
References: <16455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16455#issuecomment-228063553
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs also provides jetbrains IDEs. These are closed source IDEs and thus nixpkgs is also just a distribution platform for them. Another closed source package I know of is factorio. I'm pretty sure sublime text is also closed source and available via nixpkgs.

Also keep in mind that we can just build our own iTerm2 [because it's open source](https://github.com/gnachman/iTerm2). The current iTerm2 nix expression is just not doing that.
Update: [Just created a pr to allow iTerm2 to be built from source](https://github.com/NixOS/nixpkgs/pull/16459).
