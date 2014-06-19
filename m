From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Thu, 19 Jun 2014 21:16:15 +0000
Message-ID: <3021.c46617810@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-46617810
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this break imperative containers? I used unique per-container units originally, but replaced it with a template to support imperative containers (ba88db3cd332e439dd2090b64abb7b9942b5fc94).

What were the reloading issues exactly?
