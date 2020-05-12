From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.15.0 -> 0.15.1
Date: Tue, 12 May 2020 01:31:19 +0000
Message-ID: <87622.c627054790@nixpkgs.nixlore.dev>
In-Reply-To: <87622@nixpkgs.nixlore.dev>
References: <87622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87622#issuecomment-627054790
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trying to build this with sandboxing failed on the cargo vendor stage where it couldn't update the index.

I haven't seen this before, but I can say nothing has changed on the Rust/Cargo side that I'm aware of.  The index update does use a lot of network traffic, though, so maybe your connection just blipped?
