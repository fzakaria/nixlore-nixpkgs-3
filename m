From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: 3.30.2 -> 3.30.3
Date: Thu, 17 Jan 2019 20:36:08 +0000
Message-ID: <54205.c455322792@nixpkgs.nixlore.dev>
In-Reply-To: <54205@nixpkgs.nixlore.dev>
References: <54205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54205#issuecomment-455322792
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, not sure if this works right. Though I'm getting the same problems on `3.30.2`.

When loading a project builder hangs a long time, though it does load the project eventually. I'm getting this warning:
> 21:34:48.0778                        ide-device-manager[ 8352]:  WARNING: GbpQemuDeviceProvider failed to load: binfmt is missing from /proc/mounts
