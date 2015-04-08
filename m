From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Wed, 08 Apr 2015 08:12:26 +0000
Message-ID: <7160.c90838211@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-90838211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed Qt was pulled by `qtFaststartProgram ? true`, but I don't even see qt explicitly added to buildInputs.
