From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: fix source file hash
Date: Sat, 26 Nov 2016 16:10:38 +0000
Message-ID: <20700.c263071407@nixpkgs.nixlore.dev>
In-Reply-To: <20700@nixpkgs.nixlore.dev>
References: <20700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20700#issuecomment-263071407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confident that channels have always waited for all builds to finish (in addition to updating only if a `tested` job succeeds). EDIT: in my mind it's related to the fact that it was the point where binaries used to be uploaded to the binary cache, though that's fortunately done immediately after each build nowadays.
