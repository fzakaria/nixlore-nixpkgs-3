From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using namespaces/capabitilites to sandbox apps
Date: Sun, 14 May 2017 08:12:29 +0000
Message-ID: <25775.c301297605@nixpkgs.nixlore.dev>
In-Reply-To: <25775@nixpkgs.nixlore.dev>
References: <25775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25775#issuecomment-301297605
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well you could start by looking at firejail and what it does and how it has to update profiles.

The problem is that the applications most likely to be attacked are the ones which do a lot and legitimately need to use a lot of different syscalls.
