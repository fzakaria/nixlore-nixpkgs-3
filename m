From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.4.0 -> 1.5.0
Date: Tue, 03 May 2016 23:36:10 +0000
Message-ID: <15136.c216697081@nixpkgs.nixlore.dev>
In-Reply-To: <15136@nixpkgs.nixlore.dev>
References: <15136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15136#issuecomment-216697081
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break at least `ffmpeg_0_10`. I have a patch here because we've already tried the upgrade but I don't know yet what else will break. Will test.
