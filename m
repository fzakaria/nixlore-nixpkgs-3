From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: drop intel from videoDrivers
Date: Thu, 06 Jun 2019 16:00:57 +0000
Message-ID: <55583.c499558877@nixpkgs.nixlore.dev>
In-Reply-To: <55583@nixpkgs.nixlore.dev>
References: <55583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55583#issuecomment-499558877
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cl_get_gt_device(): error, unknown device: 3e94

@volth Coffee Lake (but not including CL-R) is supported only in their HEAD, see https://github.com/intel/beignet/commit/7e181af2ea4d37f67406f2563c0e13fa1fdbb14b

Should we move nixpkgs ahead of the release version? It's not clear if they will make another, since it's more or less dead.
