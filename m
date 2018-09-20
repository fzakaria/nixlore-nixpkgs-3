From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.1.10 -> 10.3.0
Date: Thu, 20 Sep 2018 20:41:01 +0000
Message-ID: <46921.c423325776@nixpkgs.nixlore.dev>
In-Reply-To: <46921@nixpkgs.nixlore.dev>
References: <46921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46921#issuecomment-423325776
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so, as part of trying to get automatic mounting of shared folders to work with open-vm-tools, I feel that I've tried this version update well enough to establish that things like copy/paste and manually mounting shared folders works just as well as in the previous version. I've also ran most of the binaries in the package successfully.

Unless someone else wants more testing to be done here, I'd say merge this so we get the fix that actually makes the service run at all :-)
