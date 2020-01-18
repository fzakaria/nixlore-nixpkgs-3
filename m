From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Sat, 18 Jan 2020 23:20:38 +0000
Message-ID: <77834.c575947416@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-575947416
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/67790 should have fixed cuda for ffmpeg, shouldn't it?

Can you check with strace where if/where it tries to load libcuda.so.1 from?
