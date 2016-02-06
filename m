From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfixtools: init at 0.9
Date: Sat, 06 Feb 2016 18:01:37 +0000
Message-ID: <12760.c180823146@nixpkgs.nixlore.dev>
In-Reply-To: <12760@nixpkgs.nixlore.dev>
References: <12760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12760#issuecomment-180823146
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't know about `postUnpack` and `postPatch` -- much cleaner, thanks!

Oddly, putting all three commands in `postUnpack` doesn't work ... but since I have no patches, I don't understand why.  (What happens between the two that would make the substitute work in `postPatch`?)

Anyway, I've pushed a new commit that uses this cleaner approach.

What's involved in being the maintainer for a package?
