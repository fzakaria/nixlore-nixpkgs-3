From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: Update from 1.7.14 -> 1.8.5
Date: Tue, 31 Dec 2013 07:40:41 +0000
Message-ID: <1427.c31386685@nixpkgs.nixlore.dev>
In-Reply-To: <1427@nixpkgs.nixlore.dev>
References: <1427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1427#issuecomment-31386685
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad, yeah we need to add serf. I'll build a module for it. I didn't realize that subversion implicitly accepted neon before and threw no errors when building with neon included. I'll submit a follow up as soon as i get serf built.

I added it somehow (= http and https tested to work). I think I did something 
suboptimally (including not removing neon), so your cleaning up my mess will 
be appreciated (but there is a working version, so there is no hurry).
