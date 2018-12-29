From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ffmpeg{_3_4,_4,-full}: updates
Date: Sat, 29 Dec 2018 20:52:58 +0000
Message-ID: <52444.c450519257@nixpkgs.nixlore.dev>
In-Reply-To: <52444@nixpkgs.nixlore.dev>
References: <52444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52444#issuecomment-450519257
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I built `ffmpeg_3_4` on Darwin myself and it built fine.

Something else I just noticed, you have `ffmpeg: 4.0.2 -> 4.0.3` in the commits, but `ffmpeg = ffmpeg_3 = ffmpeg_3_4` by default. `ffmpeg-full` however is a 4.* version, which is a bit odd.

Edit: Yeah I should've just read ofborg's output a bit better, the `ffmpeg-full` build does indeed fail for me with the same error.
