From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 08:45:13 +0000
Message-ID: <77855.c575532006@nixpkgs.nixlore.dev>
In-Reply-To: <77855@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#issuecomment-575532006
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream here ;) - thanks for looking into this!

Where did you hear about "3-20200107"? This version is not tagged upstream, and the commit packaged in this PR is the latest master. The next release from master is intended to become "Notion 4", as we have made some larger changes (https://notionwm.net/migration.html). Packaging the latest master under version '3' would be confusing.

This PR is related to https://github.com/NixOS/nixpkgs/pull/70610 - I guess we should compare these and merge once we release Notion 4?
