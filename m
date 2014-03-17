From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-management: Don't enable acpid.
Date: Mon, 17 Mar 2014 13:52:20 +0000
Message-ID: <1962.c37816984@nixpkgs.nixlore.dev>
In-Reply-To: <1962@nixpkgs.nixlore.dev>
References: <1962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1962#issuecomment-37816984
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that our acpid actions are empty shell scripts by default. Does that already interfere with systemd?
