From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 07 Sep 2018 15:00:09 +0000
Message-ID: <46298.c419467130@nixpkgs.nixlore.dev>
In-Reply-To: <46298@nixpkgs.nixlore.dev>
References: <46298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46298#issuecomment-419467130
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's a general issue with all packages in branched-off releases... 
We could still include the newer version in nixpkgs and name it `burp-unstable` to prevent users from thinking they really have the latest version. We use that wording a lot in nixpkgs.

But this is just a suggestion, we don't need to  add it at all unless there's clear user demand...
