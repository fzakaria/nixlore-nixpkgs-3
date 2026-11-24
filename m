From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix60.*: Add `lib.warn`
Date: Tue, 24 Nov 2026 03:39:26 +0000
Message-ID: <591252.c7121299335@nixpkgs.nixlore.dev>
In-Reply-To: <591252@nixpkgs.nixlore.dev>
References: <591252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591252#issuecomment-7121299335
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124033926.cHyvoSELM5HKFSeZx9zqk2u8k3GQykaVHyw68iYy9Oc@z>

Generally for deprecation schedules like this we: 
1. Mark as vulnerable (well now we would mark with `meta.problems.deprecated`) on stable when it goes EOL (in February)
2. Just drop it wholesale on unstable when it goes EOL (in February) 

Unless these packages are not maintained right now, there's not a huge reason to drop ahead of time.
