From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtetrinet: init at 0.7.11
Date: Thu, 16 Nov 2017 02:59:40 +0000
Message-ID: <31688.c344800698@nixpkgs.nixlore.dev>
In-Reply-To: <31688@nixpkgs.nixlore.dev>
References: <31688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31688#issuecomment-344800698
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your indentation was fine, but I removed some dependencies and the list got shorter. (Some dependencies are subsumed by autoreconfHook, perl is an internal dependency of intltool and is not directly used by gtetrinet.)
