From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo{6,7}(-headless) broken in unstable
Date: Thu, 11 Aug 2016 22:22:15 +0000
Message-ID: <17578.c239311571@nixpkgs.nixlore.dev>
In-Reply-To: <17578@nixpkgs.nixlore.dev>
References: <17578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17578#issuecomment-239311571
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this now. I think editing the sdformat/default.nix file so cmake is in the nativeBuildInputs list rather than buildInputs will fix it. I should have made that change already regardless. I'll update you after my OGRE build finishes. -_-
