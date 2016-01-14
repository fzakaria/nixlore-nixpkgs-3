From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos docs: show references to packages
Date: Thu, 14 Jan 2016 11:55:45 +0000
Message-ID: <12357.c171624656@nixpkgs.nixlore.dev>
In-Reply-To: <12357@nixpkgs.nixlore.dev>
References: <12357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12357#issuecomment-171624656
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That reason should no longer apply after this PR (except for the single case of `sane`). I think for me it now often rebuilds because of depending on git revision.
