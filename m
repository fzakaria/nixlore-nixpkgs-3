From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Tue, 26 Feb 2019 19:18:00 +0000
Message-ID: <54990.c467574262@nixpkgs.nixlore.dev>
In-Reply-To: <54990@nixpkgs.nixlore.dev>
References: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-467574262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case. Currently, only `ffmpeg-full` (not the default one) is compiled with libaom (av1) support enabled.
