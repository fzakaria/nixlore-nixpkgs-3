From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.88 -> 79.0.3945.117
Date: Mon, 20 Jan 2020 06:14:48 +0000
Message-ID: <77299.c576122967@nixpkgs.nixlore.dev>
In-Reply-To: <77299@nixpkgs.nixlore.dev>
References: <77299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77299#issuecomment-576122967
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash what do you mean by "I have yet to make it start"?
> 
> It built, but fails to start? You didn't try starting it so far?

It builds, it prints [an error][] on startup relating to having no crashpad_handler, and then it hangs. I also just realized I made a critical typo in the above (now edited): `chromiumDev` is the affected version.

[an error]: https://gist.github.com/thefloweringash/4266d9ee1f8c24089c0a5b77660343bf

> How's the situation currently on master?

It's apparently uncached. I've started a build but they take a few hours each. I'll report back when I have tested.
