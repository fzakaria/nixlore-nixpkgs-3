From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: don't set variables for gstreamer-0.10 (fix #3652)
Date: Tue, 19 Aug 2014 01:48:56 +0000
Message-ID: <3653.c52580708@nixpkgs.nixlore.dev>
In-Reply-To: <3653@nixpkgs.nixlore.dev>
References: <3653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3653#issuecomment-52580708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, wrapper is better, and I think we should not set GST_PLUGIN_SYSTEM_PATH in `environment.nix`.
