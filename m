From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Disable RT_GROUP_SCHED
Date: Wed, 05 Oct 2016 15:26:12 +0000
Message-ID: <19251.c251708282@nixpkgs.nixlore.dev>
In-Reply-To: <19251@nixpkgs.nixlore.dev>
References: <19251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19251#issuecomment-251708282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poettering also confirmed that disabling this option fixes problems regarding rtkit: https://github.com/NixOS/nixpkgs/pull/19250
