From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.10.7 -> 26.10.8
Date: Mon, 14 Dec 2026 11:28:58 +0000
Message-ID: <601976.c7697258488@nixpkgs.nixlore.dev>
In-Reply-To: <601976@nixpkgs.nixlore.dev>
References: <601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601976#issuecomment-7697258488
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214112858.svH9qRuYYK9Xq2DWroM9bZj7JyDeS_85NYv4sVUYkbE@z>

I'm happy for us to merge this (which I will once someone else also approves). Getting a new version for CVEs patched is more important than a darwin CI runner being inconsistent. The other issue might be sandboxing, with that CI runner running with sandbox=true.
