From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install runtime executables for k3b.
Date: Sat, 23 Aug 2014 09:29:59 +0000
Message-ID: <3729.c53147990@nixpkgs.nixlore.dev>
In-Reply-To: <3729@nixpkgs.nixlore.dev>
References: <3729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3729#issuecomment-53147990
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues are around real-time scheduling. I wanted transcoding support so I added transcode. I added the other files that are needed too but did not test those. If any of those packages need real-time scheduling, that's an issue with those packages, not with the dependency of k3b on them.
