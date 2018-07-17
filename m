From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: a release set for the staging branch
Date: Tue, 17 Jul 2018 08:59:26 +0000
Message-ID: <43618.c405511363@nixpkgs.nixlore.dev>
In-Reply-To: <43618@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618#issuecomment-405511363
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I imagine to have all we care for aggregated in one `release.nix`, for _all_ platforms (which can be restricted via a parameter like now &ndash; useful for platform-specific channels/jobsets).  And a corresponding `release-small.nix` for "important" things (something like this PR).
