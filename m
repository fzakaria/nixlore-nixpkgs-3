From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfbview: 0.5.4 -> 0.5.5
Date: Thu, 22 Mar 2018 23:57:53 +0000
Message-ID: <37654.c375495802@nixpkgs.nixlore.dev>
In-Reply-To: <37654@nixpkgs.nixlore.dev>
References: <37654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37654#issuecomment-375495802
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. Builds and seems to work. 
In  general, what do you think is the best way to handle this (probably rare) case: 
- let the bot set  `broken=false` after a successful build ?
- add a note in the PR that it requires human intervention ?
- just do nothing and hope someone notices before merging that `broken=true` ?
