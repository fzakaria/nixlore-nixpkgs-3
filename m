From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: align pkgname with attrname
Date: Wed, 02 Sep 2015 13:10:15 +0000
Message-ID: <9602.c137070562@nixpkgs.nixlore.dev>
In-Reply-To: <9602@nixpkgs.nixlore.dev>
References: <9602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9602#issuecomment-137070562
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I still don't understand the objection. "If we merge this, installing ffmpeg-full into an env with ffmpeg will not attempt to replace the latter by the former (it will try to have them along-side)." -- isn't that just the way things work? It will create a file conflict and the user will have to decide which of the two packages, ffmpeg or ffmpeg-full, (s)he want in the profile.
