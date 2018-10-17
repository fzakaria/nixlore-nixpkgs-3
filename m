From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementine: misses gstreamer plugins to play flac.
Date: Wed, 17 Oct 2018 15:13:35 +0000
Message-ID: <39960.c430669276@nixpkgs.nixlore.dev>
In-Reply-To: <39960@nixpkgs.nixlore.dev>
References: <39960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39960#issuecomment-430669276
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can report that #42314 fixes this issue for me on nixos-stable-18.09. Without this fix the situation is even worse, as not only FLAC files couldn't been played, but (all?) other formats like mp3 or Vorbis were affected as well.
