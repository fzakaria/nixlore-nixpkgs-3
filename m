From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: add a section about passthru
Date: Thu, 21 Jan 2016 16:17:31 +0000
Message-ID: <12524.c173621717@nixpkgs.nixlore.dev>
In-Reply-To: <12524@nixpkgs.nixlore.dev>
References: <12524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12524#issuecomment-173621717
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I haven't really thought of `meta` as a Nix feature before either. I thought that `meta` analogy would be good for people to understand it (we already have a lot of mentions that `meta` is not passed to the builder in several places), but now I see that this can be confusing because we have special support for `meta`.

I'll think how to rewrite it!
