From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: 1.5.1 -> 1.5.5
Date: Thu, 11 Oct 2018 09:53:14 +0000
Message-ID: <48086.c428894244@nixpkgs.nixlore.dev>
In-Reply-To: <48086@nixpkgs.nixlore.dev>
References: <48086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48086#issuecomment-428894244
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With versions 1.5.4+, the glad submodule isn't needed anymore, though I'll just use the hash generated from --fetch-submodules then.

That's fine for now. We generally prefer `fetchFromGitHub` (which does not fetch submodules by default) for fetching from Github repos. I suggest you change that with the next update.
