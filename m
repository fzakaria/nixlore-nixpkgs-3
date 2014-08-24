From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: Add service user ids
Date: Sun, 24 Aug 2014 20:07:42 +0000
Message-ID: <3746.c53205210@nixpkgs.nixlore.dev>
In-Reply-To: <3746@nixpkgs.nixlore.dev>
References: <3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3746#issuecomment-53205210
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'd prefer to deal with deterministic uids for services, is there any way we could use uids > 65535 for services? Maybe even uids >= 2147483648 (0x80000000)? This way we have a rediculously large pool of uids to map. I didn't realize initially that we were limitted to 100 < uids < 400.
