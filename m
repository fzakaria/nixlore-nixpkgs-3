From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: Enable support for AV1 decoding via dav1d by default
Date: Wed, 21 Aug 2019 16:14:31 +0000
Message-ID: <66527.c523530861@nixpkgs.nixlore.dev>
In-Reply-To: <66527@nixpkgs.nixlore.dev>
References: <66527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66527#issuecomment-523530861
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's really the case we should just add libaom too. I'll investigate!

@adisbladis  I just gave `libaom` a quick test with a few AV1 videos (Netflix/YouTube) and wasn't able to play any of them. At least the decoder currently doesn't seem to perform well at all (I didn't test the encoder though). See https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-482973126 and https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-522157367.
