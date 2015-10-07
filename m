From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Wed, 07 Oct 2015 09:23:26 +0000
Message-ID: <10215.c146129723@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146129723
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mayhewluke, the attribute name `foo` always refers to the version of foo that `ghcjs` has, too, so if someone runs the build with another version, she must provide that version explicitly, i.e. by passing `foo_2_0` to the build environment. If someone does this, then I'd assume that they know what they are doing.

IMHO, it's perfectly fine for those versions to not match. It's just that they _should_ match by default.
