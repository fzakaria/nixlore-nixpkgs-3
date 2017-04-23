From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg(and -full) updates, use SDL2 instead of SDL for versions >3.2
Date: Sun, 23 Apr 2017 23:33:48 +0000
Message-ID: <25132.c296497047@nixpkgs.nixlore.dev>
In-Reply-To: <25132@nixpkgs.nixlore.dev>
References: <25132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25132#issuecomment-296497047
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added another commit removing ffmpeg 3.2 and 3.1 if we would like to go forward with removing them, however, this commit can also be safely ignored if instead it would be better to keep them. Either way is fine by me. ffmpeg 3.1 is not needed anymore because nothing in the tree depends on it, so we could also go the middle ground route and only remove ffmpeg_3_1.
