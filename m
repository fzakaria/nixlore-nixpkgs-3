From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 12 Jul 2016 07:36:50 +0000
Message-ID: <3702.c231961593@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-231961593
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, NixOS has `KillUserProcesses=no` in `logind.conf` since 93c160fabc0e3b5fb3d997c840ef86a68f4bce00.
