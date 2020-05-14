From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: setup addOpenGLRunpath
Date: Thu, 14 May 2020 15:10:40 +0000
Message-ID: <87588.c628699109@nixpkgs.nixlore.dev>
In-Reply-To: <87588@nixpkgs.nixlore.dev>
References: <87588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87588#issuecomment-628699109
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - the change to `ffmpeg` causes a large rebuild, so this would need to go via staging.

Could you drop the ffmpeg commit, and open this one into staging? Happy to backport the `ffmpeg-full` one into 20.03 (and the `ffmpeg` one into `staging-20.03`, once its merged)
