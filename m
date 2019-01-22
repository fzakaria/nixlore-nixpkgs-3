From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: unbreak w/musl via upstream commits
Date: Tue, 22 Jan 2019 19:48:42 +0000
Message-ID: <54464.c456537847@nixpkgs.nixlore.dev>
In-Reply-To: <54464@nixpkgs.nixlore.dev>
References: <54464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54464#issuecomment-456537847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we can easily afford a stdenv rebuild every month.  Human time is more of a problem for me here &ndash; just deciding whether patches are mutually independent (and I don't mean failures of applying them) and which of them matter for us.
