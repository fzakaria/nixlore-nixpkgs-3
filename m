From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_4: drop
Date: Fri, 01 Jan 2027 18:38:21 +0000
Message-ID: <604795.c8288122840@nixpkgs.nixlore.dev>
In-Reply-To: <604795@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795#issuecomment-8288122840
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101183821.EYl4CgwuModh-TFDls2kIxPmxcPB0Y4Ce0bL1kVNQlM@z>

Upstream merged the PR without any changes today.

I checked and the commit is identical, so no changes are needed in our `fetchpatch2`. I'm not sure when upstream will cut a new release, but are you okay with proceeding with the merged commit as a patch, @Letgamer? It works fine, confirmed by both the author and my testing on Linux.

That would finally unblock this drop. I'm fine with waiting upstream to cut a release too if you prefer.
