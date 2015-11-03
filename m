From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperdex: blindly fix hashes of local dependencies
Date: Tue, 03 Nov 2015 15:59:11 +0000
Message-ID: <10807.c153397640@nixpkgs.nixlore.dev>
In-Reply-To: <10807@nixpkgs.nixlore.dev>
References: <10807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10807#issuecomment-153397640
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it also looks like this change doesn't update hyperdex itself so this might work. I don't know why the hash changed but I've noticed this happening before on github zips.
