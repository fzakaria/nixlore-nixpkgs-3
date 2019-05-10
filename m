From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg-full: nvenc doesn't imply nonfree licensing
Date: Fri, 10 May 2019 09:17:31 +0000
Message-ID: <55442.c491220982@nixpkgs.nixlore.dev>
In-Reply-To: <55442@nixpkgs.nixlore.dev>
References: <55442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55442#issuecomment-491220982
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were fast to react! Thanks for your effort to clarify.
It makes a lot more sense when replacing `nvidia-video-sdk` with `nv-codec-headers` entirely.

@jacereda would you care to also update `nv-codec-headers` and correct its license (MIT and not GPL3) in another commit?
Or it can be another PR if you prefer (it would also impact handbrake and mpv but I don't expect much breakage from this bump)
