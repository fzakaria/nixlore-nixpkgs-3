From: "palmeida" <palmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Fri, 23 Feb 2018 21:21:34 +0000
Message-ID: <28833.c368142005@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-368142005
X-GitHub-Login: palmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob I agree, it's such a simple change, if you tested it and I tested the "end result", it should be fine.
