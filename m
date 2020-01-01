From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimer: init at 1.12.0
Date: Wed, 01 Jan 2020 03:33:41 +0000
Message-ID: <75029.c570017634@nixpkgs.nixlore.dev>
In-Reply-To: <75029@nixpkgs.nixlore.dev>
References: <75029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75029#issuecomment-570017634
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of `mkDerivation` is so that wrapping is done correctly since this is a qt app.

I'll simplify `rev` to what you suggest as it's cleaner and probably better supported -- the `refs/tags/` bit is to ensure the tag is used not a branch that may have that name (habit picked up after seeing this happen a time or three :)).

It doesn't seem to generally be a problem, I should probably start doing it that way by default O:).
