From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME v2 [support for wildcard certificates]
Date: Sun, 19 Jan 2020 16:01:48 +0000
Message-ID: <35168.c576019231@nixpkgs.nixlore.dev>
In-Reply-To: <35168@nixpkgs.nixlore.dev>
References: <35168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35168#issuecomment-576019231
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The acme NixOS module was migrated to use the ACMEv2 endpoint in https://github.com/NixOS/nixpkgs/pull/71291 (master) and https://github.com/NixOS/nixpkgs/pull/71953 (19.09), closing this issue.

DNS-01 challenge is worked on in https://github.com/NixOS/nixpkgs/pull/77578, please test!
