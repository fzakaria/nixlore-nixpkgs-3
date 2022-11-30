From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg has two different implementations
Date: Wed, 30 Nov 2022 19:58:53 +0000
Message-ID: <15930.c1332671444@nixpkgs.nixlore.dev>
In-Reply-To: <15930@nixpkgs.nixlore.dev>
References: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930#issuecomment-1332671444
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How were the options enabled for our current `ffmpeg` determined?  

`ffmpeg-full` should obviously enable all free options. A `ffmpeg-full-unfree` could also be added for a ffmpeg with everything (including unfree) enabled.

We already provide a `ffmpeg-headless` for purposes that don't require things like SDL, pipewire, X etc. and for bootstrapping.

As for `ffmpeg-minimal`, I wonder what options that should have enabled because at some point, too minimal becomes useless.
