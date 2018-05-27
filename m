From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Sun, 27 May 2018 08:46:45 +0000
Message-ID: <41123.c392315577@nixpkgs.nixlore.dev>
In-Reply-To: <41123@nixpkgs.nixlore.dev>
References: <41123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41123#issuecomment-392315577
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea &ndash; odd minor numbers are unstable/development now; see e.g. https://lists.isc.org/pipermail/bind-announce/2018-May/001092.html

EDIT: let's also fix repology in this respect https://github.com/repology/repology/issues/316#issuecomment-392315693
