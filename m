From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Fri, 18 Dec 2026 00:12:54 +0000
Message-ID: <601375.r6402243264@nixpkgs.nixlore.dev>
In-Reply-To: <601375@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#pullrequestreview-6402243264
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, diff looks mostly good.
I've tested the update script by downgrading the package and running it, though I only exercised the `get_latest_snapshot_url` path. Comparing it with soloist's, the main logic of the uploading is the same and I believe it works, also I found yours easier to read.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
