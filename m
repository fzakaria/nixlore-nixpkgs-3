From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfbview: 0.5.4 -> 0.5.5
Date: Thu, 22 Mar 2018 21:17:37 +0000
Message-ID: <37654.c375460511@nixpkgs.nixlore.dev>
In-Reply-To: <37654@nixpkgs.nixlore.dev>
References: <37654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37654#issuecomment-375460511
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package  was marked broken in #36654 , but has recently been fixed according to upstream maintainer. @ryantm how does your tool handle packages marked as broken? Did it really successfully build this before making the PR (according to ofborg above it's still marked as broken). 
But in this case it might be worth trying to see if it builds with `broken=false`.
