From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: add dependencies needed to enable all backends
Date: Thu, 14 Dec 2017 22:26:18 +0000
Message-ID: <32678.c351855160@nixpkgs.nixlore.dev>
In-Reply-To: <32678@nixpkgs.nixlore.dev>
References: <32678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32678#issuecomment-351855160
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill pqiv is a desktop application, so such things as libarchive, libwebp, poppler, imagemagick, ffmpeg are likely present anyway: just add everything by default. Why do you want gtk2?
