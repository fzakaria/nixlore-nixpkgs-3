From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC can no longer any link executables
Date: Thu, 26 Sep 2019 17:45:21 +0000
Message-ID: <69023.c535613352@nixpkgs.nixlore.dev>
In-Reply-To: <69023@nixpkgs.nixlore.dev>
References: <69023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69023#issuecomment-535613352
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would have surprised me a bit if it helped against that symptom -- my patch fixes that DWARF-enabling is skipped completely.
