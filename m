From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Gstreamer cleanup
Date: Sun, 31 Jul 2016 16:30:23 +0000
Message-ID: <17401.c236439907@nixpkgs.nixlore.dev>
In-Reply-To: <17401@nixpkgs.nixlore.dev>
References: <17401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17401#issuecomment-236439907
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That probably won't help, as the plugins tend to be not-found unless some variables are set during runtime, IIRC. I think `wrapGAppsHook` can already do that automatically, based on your build inputs.
