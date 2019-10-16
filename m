From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 16 Oct 2019 21:19:44 +0000
Message-ID: <71251.c542896313@nixpkgs.nixlore.dev>
In-Reply-To: <71251@nixpkgs.nixlore.dev>
References: <71251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71251#issuecomment-542896313
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This made me realize that since the unpacked extensions and the combined extensions derivation are both completely independent of the VSCode version they'll eventually be used for, I could remove their dependency on it.
