From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: download using token, not password
Date: Sat, 15 Sep 2018 00:50:27 +0000
Message-ID: <46586.c421518328@nixpkgs.nixlore.dev>
In-Reply-To: <46586@nixpkgs.nixlore.dev>
References: <46586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46586#issuecomment-421518328
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out I should use `preHook` and `failureHook`. I added the info about factorio.com/profile. I will squash these commits after review, but they are close to final, now.

note to self: separate version bump into its own commit
