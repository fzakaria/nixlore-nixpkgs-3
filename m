From: "MisterKartoffel" <MisterKartoffel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swayfx-unrapped
Date: Tue, 15 Dec 2026 14:42:55 +0000
Message-ID: <602751.c7738734530@nixpkgs.nixlore.dev>
In-Reply-To: <602751@nixpkgs.nixlore.dev>
References: <602751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602751#issuecomment-7738734530
X-GitHub-Login: MisterKartoffel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215144255.vRJKo17ZfuuuBqZ6wByazB5L89sni413odOyYKktqRQ@z>

> I think it was fixed for `swayfx-unwrapped` in [634ef3a](https://github.com/NixOS/nixpkgs/commit/634ef3af2c3c0ea527e2a849ff8c695f8c732ad1).

That fix is for `sway-unwrapped`, different package. `swayfx-unwrapped` may need a similar patch, which is a bit of work duplication, but hey.
`swayfx` has not merged the fix upstream (wlrfx/swayfx#638) as of writing this, unlike `sway` (swaywm/sway#9286).
