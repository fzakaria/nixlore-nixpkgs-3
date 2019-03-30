From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileSlurp: 9999.25 -> 9999.26
Date: Sat, 30 Mar 2019 14:55:46 +0000
Message-ID: <57977.c478253286@nixpkgs.nixlore.dev>
In-Reply-To: <57977@nixpkgs.nixlore.dev>
References: <57977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57977#issuecomment-478253286
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not have the equivalent upgrade in staging-19.03. @volth can you provide guidance in the better way to handle updating File-Slurp for 19.03? Thank you!

(Is it as simple as to wait staging merges in master, and then backport those specific upgrades to staging-19.03 once merged?)
