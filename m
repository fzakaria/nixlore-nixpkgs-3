From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Tue, 23 May 2017 14:24:51 +0000
Message-ID: <19045.c303414764@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-303414764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been waiting for staging to finish building the single evaluation for about a week now.  I'll probably have to cancel, merge master and redo yet again, but there's been almost no staging jobs run recently anyway, so I'm waiting for an optimal time to reevaluate.  Staging is a low-priority jobset on purpose, but our current practice just doesn't work, as master seems to have finished more builds than staging during the past week.

I understand it's often not obvious that a change causes a mass rebuild, and that's why I consider it important to make it easier, via pushing detection into CI.
