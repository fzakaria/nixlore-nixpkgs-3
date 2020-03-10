From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 73.0.1 -> 74.0
Date: Tue, 10 Mar 2020 16:10:08 +0000
Message-ID: <82257.c597172277@nixpkgs.nixlore.dev>
In-Reply-To: <82257@nixpkgs.nixlore.dev>
References: <82257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82257#issuecomment-597172277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compiled one needs:
 - revert d4446c563d5 (patch included in 74.0)
 - nss update: #82247

(maybe something else as well?)
