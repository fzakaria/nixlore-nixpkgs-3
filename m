From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Tue, 18 Feb 2020 08:22:12 +0000
Message-ID: <75160.c587336852@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-587336852
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next phase is what @lheckemann noticed: there are at least 37 more fonts in the xorg attrset that needs to be taken care of. Hopefully their structure is strict enough to create a hook or something to generate the otb automatically.
