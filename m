From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithHoogle broken
Date: Tue, 30 Aug 2016 21:04:13 +0000
Message-ID: <17540.c243580371@nixpkgs.nixlore.dev>
In-Reply-To: <17540@nixpkgs.nixlore.dev>
References: <17540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17540#issuecomment-243580371
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've actually been looking into this off and on for the last few weeks, and I think it's going to require a change to hoogle itself to do it well (that is, local links work, etc.).

I opened up an issue on it (ndmitchell/hoogle#182), the change to hoogle should be falling-down-easy, as Neil outlines, and dropping it into place very straightforward.
