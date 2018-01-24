From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS versioning
Date: Wed, 24 Jan 2018 09:26:41 +0000
Message-ID: <34217.c360070865@nixpkgs.nixlore.dev>
In-Reply-To: <34217@nixpkgs.nixlore.dev>
References: <34217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34217#issuecomment-360070865
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that ghcjs is frequently broken in Nixpkgs and it often takes several weeks before someone notices and/or bothers to spend time fixing the issue. Therefore, I wonder whether supporting *multiple versions* is a good idea? Personally, I'd be perfectly happy to have *one* ghcjs package set and to base that one on the 8.2.x branch. I don't think we gain much by trying support multiple versions.

Cc: @basvandijk
