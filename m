From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: 1.0.0-errata1 -> 2.0.0
Date: Sat, 23 May 2020 00:18:29 +0000
Message-ID: <88439.c632952774@nixpkgs.nixlore.dev>
In-Reply-To: <88439@nixpkgs.nixlore.dev>
References: <88439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88439#issuecomment-632952774
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Building ffmpeg_4 inadvertently tests building libaom due to https://github.com/NixOS/nixpkgs/pull/72941/files#r429495248. ffmpeg-full would not include libaom support without it.)
