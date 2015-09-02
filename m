From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: align pkgname with attrname
Date: Wed, 02 Sep 2015 13:01:23 +0000
Message-ID: <9602.c137065901@nixpkgs.nixlore.dev>
In-Reply-To: <9602@nixpkgs.nixlore.dev>
References: <9602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9602#issuecomment-137065901
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we merge this, installing `ffmpeg-full` into an env with `ffmpeg` will not attempt to replace the latter by the former (it will try to have them along-side).
