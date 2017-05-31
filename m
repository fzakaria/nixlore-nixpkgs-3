From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmdliner: 0.9.8 -> 1.0.0, ocp-indent: 1.5.2 -> 1.6.0
Date: Wed, 31 May 2017 20:24:18 +0000
Message-ID: <26195.c305306159@nixpkgs.nixlore.dev>
In-Reply-To: <26195@nixpkgs.nixlore.dev>
References: <26195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26195#issuecomment-305306159
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which version should be the default: `cmdliner-0.9.8` or `cmdliner-1.0.0`?

I have prepared a fix where the old  `cmdliner-0.9.8 ` is the default, and `ocp-indent` depends explicitly on `cmdliner-1.0.0`.

Refer to PR https://github.com/NixOS/nixpkgs/pull/26286.

cc @vbgl
