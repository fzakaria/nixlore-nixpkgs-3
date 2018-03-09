From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 01:19:03 +0000
Message-ID: <36583.r102519047@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#pullrequestreview-102519047
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me. We will eventually have a notion of `patchBuildtimeShebangs` that will be more appropriate in `postPatch`, but since it doesn't exist yet this will just fail on cross. We can fix that later.

Reviewed-by: shlevy <shlevy@users.noreply.github.com>
