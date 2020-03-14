From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/security/b3sum: fix cargo hash
Date: Sat, 14 Mar 2020 03:17:44 +0000
Message-ID: <82515.c599003630@nixpkgs.nixlore.dev>
In-Reply-To: <82515@nixpkgs.nixlore.dev>
References: <82515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82515#issuecomment-599003630
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that `b3sum` is OK on master; is there a way to get the old package from the 20.03 branch (binary cache maybe?) and diff against what you have here?  I'd be curious what happened, and why it doesn't impact master.
