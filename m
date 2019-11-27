From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim Segmentation Fault
Date: Wed, 27 Nov 2019 09:39:44 +0000
Message-ID: <74286.c559009039@nixpkgs.nixlore.dev>
In-Reply-To: <74286@nixpkgs.nixlore.dev>
References: <74286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74286#issuecomment-559009039
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a known-good nixos revision and a known-bad nixos revision you could try [bisecting](https://git-scm.com/docs/git-bisect) the issue.
