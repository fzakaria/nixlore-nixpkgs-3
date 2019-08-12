From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (JavaFXSceneBuilder): Init at version 2
Date: Mon, 12 Aug 2019 14:50:30 +0000
Message-ID: <51564.c520457472@nixpkgs.nixlore.dev>
In-Reply-To: <51564@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564#issuecomment-520457472
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually `autoPatchelf` is not able to find `libavcodec.so.53` and `libavformat.so.53`. Any idea how to include those? Neither importing `ffmpeg` nor `libav` respectively would fix this. :thinking:
