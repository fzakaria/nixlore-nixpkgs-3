From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: init at Debian version
Date: Tue, 10 May 2016 08:31:02 +0000
Message-ID: <15337.c218092091@nixpkgs.nixlore.dev>
In-Reply-To: <15337@nixpkgs.nixlore.dev>
References: <15337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15337#issuecomment-218092091
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, didn't mean to imply that, just wanted to make sure we were on the same page. I'm new to Nix, so this is exactly the feedback I was looking for.

My main question now would be which of the lesspipe implementations would be best to include in nixpkgs. This one or the alternative I proposed in #15338. The two seem unrelated but provide roughly the same functionality.

Pros for this one ("Debian"):
- It's what I'm used to, but started here only because I started by looking at the Debian package.
- Debian users have this enabled by default, so it has probably seen more testing.
- Smaller and simpler.

Pros for #15338 ("lesspipe.sh"):
- Packaged separately.
- Doesn't need patching for using `tempfile`.
- More recently updated.
- Supports more file formats?

I don't have a real preference, so if anyone else has I'll just follow that.
