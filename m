From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: fix supported platforms
Date: Mon, 08 May 2017 00:25:47 +0000
Message-ID: <25597.c299746773@nixpkgs.nixlore.dev>
In-Reply-To: <25597@nixpkgs.nixlore.dev>
References: <25597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25597#issuecomment-299746773
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a little confusing because Docker supports macOS. This works by running everything in a Linux VM though. AFAICT advisor runs on the Linux VM in these cases not Mac OS.
