From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty using separate repository?
Date: Tue, 24 Apr 2018 22:51:20 +0000
Message-ID: <39446.c384104370@nixpkgs.nixlore.dev>
In-Reply-To: <39446@nixpkgs.nixlore.dev>
References: <39446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39446#issuecomment-384104370
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not dangerous. All I did was replacing git dependencies by submodules in this commit https://github.com/Mic92/alacritty/commit/4987fb1e8e1cc31441a927eb60465618899f8c71
It is even mentioned in the comment above. Reason is that buildRustCrate cannot handle git dependencies at the moment.
I also would not call it out-dated it was last updated at 2018-03-04.
