From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Wed, 22 Aug 2018 13:04:06 +0000
Message-ID: <40826.c415024247@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-415024247
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird thing is that the code generating the combined packages wasn't changed. But it uses a lot of perl scripts, and the update to perl 5.28 in the same staging iteration may be a factor too.
