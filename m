From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktouch: fix build failure due to dependecy missing
Date: Thu, 21 Feb 2019 07:06:21 +0000
Message-ID: <56103.c465886468@nixpkgs.nixlore.dev>
In-Reply-To: <56103@nixpkgs.nixlore.dev>
References: <56103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56103#issuecomment-465886468
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it now builds on both our linux platforms.  I suppose there was some significant change on master between the PR being filed and merged.

Does it run for you?  For me it exits with
> can't find resource: "schemata/data.xsd"

but I do know _some_ KDE won't run for me due to not having Plasma installed system-wide.  In any case, this PR seems a strict improvement.
