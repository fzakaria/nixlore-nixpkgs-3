From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent: Limit the amount of time it keeps a key
Date: Sun, 16 Nov 2014 20:40:13 +0000
Message-ID: <4981.c63237868@nixpkgs.nixlore.dev>
In-Reply-To: <4981@nixpkgs.nixlore.dev>
References: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981#issuecomment-63237868
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the default should be `null` (no timeout). I don't want to have to re-enter my passphrase all the time, it defeats the whole purpose of ssh-agent.
