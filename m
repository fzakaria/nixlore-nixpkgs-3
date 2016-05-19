From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages are missing source repositories
Date: Thu, 19 May 2016 12:22:38 +0000
Message-ID: <15558.c220308292@nixpkgs.nixlore.dev>
In-Reply-To: <15558@nixpkgs.nixlore.dev>
References: <15558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15558#issuecomment-220308292
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda can you elaborate a bit on this ticket? I wasn't aware of a standard that dictated that the `src` attribute be populated, since sometimes packages will need `srcs` or have custom build processes that amalgamate a collection of different sources. Does the documentation promise somewhere that `src` will be defined, or is there something else that suggests that one should always expect it to be defined?
