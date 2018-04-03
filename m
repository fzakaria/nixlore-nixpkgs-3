From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers: private networking broken with linux 4.14 and systemd 238
Date: Tue, 03 Apr 2018 09:10:58 +0000
Message-ID: <38341.c378182553@nixpkgs.nixlore.dev>
In-Reply-To: <38341@nixpkgs.nixlore.dev>
References: <38341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38341#issuecomment-378182553
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebuilding with kernel headers downgraded to 4.14, the issue is still there - so that's not the cause.
