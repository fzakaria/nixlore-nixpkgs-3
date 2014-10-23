From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pidgin wrapper and a patch to look for plugins
Date: Thu, 23 Oct 2014 10:42:25 +0000
Message-ID: <4577.c60221128@nixpkgs.nixlore.dev>
In-Reply-To: <4577@nixpkgs.nixlore.dev>
References: <4577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4577#issuecomment-60221128
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not so, I have a new expression `pidginWrapper` which gets overriden and is just a buildEnv inside. I've added a patch to `pidgin` to support that, though, but that's one-time rebuild.
