From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build xdg-desktop-portal-kde on unstable
Date: Wed, 16 Jan 2019 11:39:57 +0000
Message-ID: <54002.c454749018@nixpkgs.nixlore.dev>
In-Reply-To: <54002@nixpkgs.nixlore.dev>
References: <54002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54002#issuecomment-454749018
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning after looking into the error, it seems that cups should be a `propagatedBuildInput` of `qtbase`.
