From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Sat, 14 Dec 2019 16:28:02 +0000
Message-ID: <73223.c565731900@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-565731900
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on latest master.

With all the back and forth w.r.t restarting socket units (https://github.com/NixOS/nixpkgs/pull/73871), it might make sense to keep systemd-powered socket activation outside this PR.

@aanderse, WDYT?
