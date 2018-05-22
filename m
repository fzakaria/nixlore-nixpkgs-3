From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pants: 1.5.0 -> 1.6.0
Date: Tue, 22 May 2018 16:01:07 +0000
Message-ID: <40403.c391046268@nixpkgs.nixlore.dev>
In-Reply-To: <40403@nixpkgs.nixlore.dev>
References: <40403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40403#issuecomment-391046268
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@backuitist I assume you're on Linux? Can you check the file it complains about (with ldd or objdump or similar) and see if there's anything weird about it? At some point I had our pants package pre-downloading the native engine stuff but took that out because it was a pain to maintain. Now that a bug has been fixed in the darwin rust support (thanks @matthewbauer!) I want to make the native engine a proper source build again.
