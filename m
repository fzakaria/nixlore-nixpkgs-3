From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Server no longer starts up
Date: Thu, 27 Oct 2016 20:05:45 +0000
Message-ID: <19930.c256753936@nixpkgs.nixlore.dev>
In-Reply-To: <19930@nixpkgs.nixlore.dev>
References: <19930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19930#issuecomment-256753936
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems likely to be caused by c2922a915. On my machine X logs correctly, probably because `lightdm` also solves it in some way. Apparently `slim` doesn't, judging from your report.
