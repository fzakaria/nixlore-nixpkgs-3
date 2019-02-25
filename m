From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Mon, 25 Feb 2019 19:36:16 +0000
Message-ID: <51803.c467151578@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#issuecomment-467151578
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just found it strange that networkmanager would start a service with "connman" in its name as they seem to be completly different projects

This is [coming from upstream](https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/src/iwd.service.in).
