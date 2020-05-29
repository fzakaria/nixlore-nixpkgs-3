From: "dankegel" <dankegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Fri, 29 May 2020 01:38:08 +0000
Message-ID: <86159.c635706673@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-635706673
X-GitHub-Login: dankegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you set LDFLAGS right before invoking meson, and thereby not affect other build systems?

Also, you're welcome :-)  Gotta do something with this involuntary time off!
