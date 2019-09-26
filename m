From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl-gui: init at 0.4
Date: Thu, 26 Sep 2019 22:20:14 +0000
Message-ID: <69343.c535707682@nixpkgs.nixlore.dev>
In-Reply-To: <69343@nixpkgs.nixlore.dev>
References: <69343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69343#issuecomment-535707682
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>MrS0m30n3/youtube-dl-gui#380 is worrying.

oh no. then we might not add an unmaintained package with issue.

I hope there will be an active fork or another GUI.

>did you manage to test the ffmpeg stuff?

no. but i did now.

I selected "mp3" as format and added a youtube video. It was downloaded 100% as webm and then status error. I can play the webm, but it has no image, just audio. Same with vorbis and m4a.

When selecting webm, the video has no audio.

mp4 works. it is the default.

maybe the ffmpeg package is missing codecs?
