From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Sandbox the systemd service
Date: Mon, 02 Dec 2019 18:48:29 +0000
Message-ID: <63840.c560528573@nixpkgs.nixlore.dev>
In-Reply-To: <63840@nixpkgs.nixlore.dev>
References: <63840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63840#issuecomment-560528573
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the service and the test due to (at least) `preStart` failing.
