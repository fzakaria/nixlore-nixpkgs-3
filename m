From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: support adding extra packages to service PATH
Date: Fri, 05 Jan 2018 04:27:14 +0000
Message-ID: <33439.c355470144@nixpkgs.nixlore.dev>
In-Reply-To: <33439@nixpkgs.nixlore.dev>
References: <33439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33439#issuecomment-355470144
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would still prefer [patching the plugin loader](https://github.com/NixOS/nixpkgs/issues/33366#issuecomment-354947863) – that way, you can run the file manually. If closure size is an issue, there are split outputs.
