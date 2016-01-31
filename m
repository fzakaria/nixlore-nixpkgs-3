From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: No device wait for ip address + test
Date: Sun, 31 Jan 2016 21:31:29 +0000
Message-ID: <9836.c177620128@nixpkgs.nixlore.dev>
In-Reply-To: <9836@nixpkgs.nixlore.dev>
References: <9836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9836#issuecomment-177620128
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I like this! This would allow to just put the containers veth into a bridge on the host-side and do everything else inside the container (see #12736 :smiley: ).
