From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmd: Adding gcc runtime dependency
Date: Sat, 05 Dec 2015 08:49:46 +0000
Message-ID: <11327.c162162090@nixpkgs.nixlore.dev>
In-Reply-To: <11327@nixpkgs.nixlore.dev>
References: <11327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11327#issuecomment-162162090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC I tested on the commit as pushed, but the problem is in things deep in nixpkgs, so it shouldn't matter. I assume the plan is to leave the older version only for the purpose of bootstrapping newer ones (by default).
