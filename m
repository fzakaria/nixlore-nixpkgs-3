From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Sat, 03 Dec 2016 17:17:38 +0000
Message-ID: <20844.c264652259@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264652259
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the script should be attached to the passthru of `src` instead of the passthru of the derivation we're eventually building, and not meta. What do you think @garbas ? Is this a trivial change to make?

Edit: anyway, it's not that important
