From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] offlineimap: add proxy dependency
Date: Thu, 26 Dec 2019 10:20:00 +0000
Message-ID: <76347.c569031957@nixpkgs.nixlore.dev>
In-Reply-To: <76347@nixpkgs.nixlore.dev>
References: <76347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76347#issuecomment-569031957
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A print by nix path-info -S before and after:

While keeping an eye on the closure-size is a good thing to avoid a bloated system-closure, I don't think that an increase of 3MB for an end-user application are a bad thing.
