From: "mkenigs" <mkenigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: wrapPython: only inject Python code, don't wrap with makeWrapper
Date: Thu, 01 Apr 2021 03:01:51 +0000
Message-ID: <58174.c811602493@nixpkgs.nixlore.dev>
In-Reply-To: <58174@nixpkgs.nixlore.dev>
References: <58174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58174#issuecomment-811602493
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks! Didn't quite understand what you said about merging `-s`. Looks like that needs to be updated to respect `permitUserSite`, but are there ever other arguments passed to the shebang?
