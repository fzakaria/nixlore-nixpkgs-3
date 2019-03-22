From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: possible further enhancements
Date: Fri, 22 Mar 2019 06:04:38 +0000
Message-ID: <58109.c475504741@nixpkgs.nixlore.dev>
In-Reply-To: <58109@nixpkgs.nixlore.dev>
References: <58109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58109#issuecomment-475504741
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like HEVC requires using the system ffmpeg (based on https://cs.chromium.org/chromium/src/third_party/ffmpeg/chromium/config/Chromium/linux/x64/config.h?g=0&l=798) and I can't seem to get that to work yet.
