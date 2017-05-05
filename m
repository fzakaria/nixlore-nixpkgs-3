From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github issue template: add sandboxing info
Date: Fri, 05 May 2017 20:01:37 +0000
Message-ID: <25385.c299562145@nixpkgs.nixlore.dev>
In-Reply-To: <25385@nixpkgs.nixlore.dev>
References: <25385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25385#issuecomment-299562145
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi good idea. I think this can be improved with a `|| echo no` for systems that don't have that file at all.

@matthewbauer it's also a good idea, probably better in the long run but it's expanding the scope of the PR
