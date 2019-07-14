From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add modprobe.d config options for stage 1 (initrd)
Date: Sun, 14 Jul 2019 21:02:37 +0000
Message-ID: <64737.c511235165@nixpkgs.nixlore.dev>
In-Reply-To: <64737@nixpkgs.nixlore.dev>
References: <64737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64737#issuecomment-511235165
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer for the two to be merged to avoid to duplicate the configuration, but It should be possibile to have both: there could be something like `initrd.copyModprobeConfig`.
