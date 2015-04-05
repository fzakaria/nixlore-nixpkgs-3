From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Sun, 05 Apr 2015 20:36:28 +0000
Message-ID: <7160.c89847849@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-89847849
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, with these changes,
- `ffmpeg_0_10`
- `ffmpeg_0`
- `ffmpeg_1`
- `ffmpeg_2_2`
- `ffmpeg`(2.5.4)
- `ffmpeg-full` 

all build on Darwin (10.10.2) without error.
