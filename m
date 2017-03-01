From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.03
Date: Wed, 01 Mar 2017 21:24:22 +0000
Message-ID: <23253.c283474905@nixpkgs.nixlore.dev>
In-Reply-To: <23253@nixpkgs.nixlore.dev>
References: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253#issuecomment-283474905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alibabzo: I see `-- Downloading: libb64-1.2.1.zip` in the log.  Normal builds aren't allowed networking iff sandboxing is used.
