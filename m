From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detect brcmfmac requirement
Date: Sun, 04 Oct 2015 00:35:19 +0000
Message-ID: <9971.c145302740@nixpkgs.nixlore.dev>
In-Reply-To: <9971@nixpkgs.nixlore.dev>
References: <9971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9971#issuecomment-145302740
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(and, yeah, `not-detected` already enables all firmware but ideally you'd delete that import once you're sure all your hardware has been, well, detected)
