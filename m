From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Use symlinkJoin for wrappers
Date: Wed, 27 Apr 2016 11:02:37 +0000
Message-ID: <15002.c215050020@nixpkgs.nixlore.dev>
In-Reply-To: <15002@nixpkgs.nixlore.dev>
References: <15002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15002#issuecomment-215050020
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this won't work because those wrappers often need to refer to `$out` of `buildEnv`, but I'm not sure if this can't be solved somehow...
