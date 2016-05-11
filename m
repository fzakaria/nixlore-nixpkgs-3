From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm-contrib: e13988 -> 9bebe3
Date: Wed, 11 May 2016 14:28:37 +0000
Message-ID: <15369.c218476551@nixpkgs.nixlore.dev>
In-Reply-To: <15369@nixpkgs.nixlore.dev>
References: <15369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15369#issuecomment-218476551
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stumpwm-contrib` isn't a real package - we just fetch it in case the user activates it. No need for a version.

I'll have to test this PR with a friend who uses stumpwm (I moved to herbstluftwm some time ago) to check if the new way of handling `contrib` is compatible with our packaging approach.
