From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox: enable libsndfile, amr-nb, amr-wb
Date: Mon, 21 Sep 2015 10:05:22 +0000
Message-ID: <9824.c141930928@nixpkgs.nixlore.dev>
In-Reply-To: <9824@nixpkgs.nixlore.dev>
References: <9824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9824#issuecomment-141930928
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat My understanding is: the AMR packages (amrnb, amrwb) in the nixpkgs are marked as unfree, so that if sox is linked with them, we cannot redistribute the binary and it should be marked as unfree. Some packages (i.e. libav and ffmpeg-full) change its license depending on linked libraries.
I'm not sure whether the AMR packages are really unfree or not.
