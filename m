From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Tue, 08 Apr 2014 18:17:36 +0000
Message-ID: <2159.c39882841@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39882841
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not only whether patents can be shipped by default or not. Does nixos want to be a libre by default os or not? As a free software user, I'd like to have sane free defaults. The fact that @bluescreen303 says "there's no desire", that's subjective, yet has to be decided as project goal.
If it turns out that any software depends on faac, it can override faacSupport. I don't think any package particularly depends on faac, it can be viewed more of a plugin, so in my opinion it's not a critical change. We made more invasive changes (like gsettings schemas :P).
I underline again the fact that ffmpeg does not support faac by default, and that it breaks CI for many packages.
