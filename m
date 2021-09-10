From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS evaluation speed regression
Date: Fri, 10 Sep 2021 23:01:43 +0000
Message-ID: <79943.c917260630@nixpkgs.nixlore.dev>
In-Reply-To: <79943@nixpkgs.nixlore.dev>
References: <79943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79943#issuecomment-917260630
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written down my thoughts in [NixOS always imports all modules]( https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-917257915).

It's a low tech solution, which makes it viable. Also with flakes we'll need the same transformation to happen anyway.
