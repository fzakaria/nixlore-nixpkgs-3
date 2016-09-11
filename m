From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move to explicit gtk2 and gtk3 choice
Date: Sun, 11 Sep 2016 09:34:22 +0000
Message-ID: <18498.c246171068@nixpkgs.nixlore.dev>
In-Reply-To: <18498@nixpkgs.nixlore.dev>
References: <18498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18498#issuecomment-246171068
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, better remove it than redirect, but those are just nitpicks. New code should reference `gtk3` in any case (or `gtk2` if really superior).
