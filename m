From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.7 -> 1.9.1
Date: Sun, 18 Dec 2016 08:46:07 +0000
Message-ID: <21173.c267810098@nixpkgs.nixlore.dev>
In-Reply-To: <21173@nixpkgs.nixlore.dev>
References: <21173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21173#issuecomment-267810098
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc vbox syncing is terribly slow if there are lots of files in you synced folder. If there aren't that many files - it works okay. In projects, where we have lots of files we use rsync syncing, which works quite okay. The only problem with rsync syncing is that it is one way: Host -> VM.
