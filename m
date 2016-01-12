From: "ftrvxmtrx" <ftrvxmtrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update spotify to 1.0.19.106
Date: Tue, 12 Jan 2016 23:02:50 +0000
Message-ID: <12191.c171090342@nixpkgs.nixlore.dev>
In-Reply-To: <12191@nixpkgs.nixlore.dev>
References: <12191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12191#issuecomment-171090342
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christopher-l I guess you removed `ffmpeg_0_10` dependency accidentally. It's still needed for local files playback, otherwise it just segfaults, please add it back.
