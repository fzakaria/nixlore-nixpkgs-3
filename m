From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Mon, 12 Nov 2018 22:35:50 +0000
Message-ID: <47690.c438052392@nixpkgs.nixlore.dev>
In-Reply-To: <47690@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#issuecomment-438052392
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we could package this step up into a hook that could be added to `buildInputs`? That's probably a separate refactoring, though.
