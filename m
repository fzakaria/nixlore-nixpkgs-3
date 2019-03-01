From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Filezilla fails to build on Nixos Unstable
Date: Fri, 01 Mar 2019 23:51:43 +0000
Message-ID: <56505.c468852362@nixpkgs.nixlore.dev>
In-Reply-To: <56505@nixpkgs.nixlore.dev>
References: <56505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56505#issuecomment-468852362
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau the easiest solution would be to add the configure flag `--with-pugixml=builtin`.

@peterhoeg feel free to mention even a WIP branch w/ gtk3. I have been trying these days to update FileZilla myself, did so, but it segfaults every time I'm opening the Site Manager.
