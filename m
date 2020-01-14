From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mailman, postorius, and hyperkitty to their respective latest versions
Date: Tue, 14 Jan 2020 22:45:56 +0000
Message-ID: <75782.c574409725@nixpkgs.nixlore.dev>
In-Reply-To: <75782@nixpkgs.nixlore.dev>
References: <75782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75782#issuecomment-574409725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't forgot to add a comment to the patch describing what it's doing:
```
  # Fix for networkx 2.4, remove >1.3.1
  fetchpatch ....
```

Ironically, this is related to https://github.com/networkx/networkx/issues/3750
