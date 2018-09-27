From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd: sockets for socketActivation are not always correctly ordered
Date: Thu, 27 Sep 2018 16:40:35 +0000
Message-ID: <47421.c425161319@nixpkgs.nixlore.dev>
In-Reply-To: <47421@nixpkgs.nixlore.dev>
References: <47421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47421#issuecomment-425161319
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now it seems related to the number of `ListenStream` lines. When `rspamd-controller-1.socket` only has one `ListenStream` the ordering is correct.
