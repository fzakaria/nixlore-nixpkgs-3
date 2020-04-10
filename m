From: "arttuys" <arttuys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Fri, 10 Apr 2020 00:03:51 +0000
Message-ID: <15516.c611809887@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-611809887
X-GitHub-Login: arttuys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything new so far?

I ran into this same issue, and implemented an ad-hoc patch on my system using YorikSar's workaround [here](https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-420433116). The workaround has worked fine so far, but ideally I'd use an official solution as to avoid accidentally breaking it during an upgrade.
