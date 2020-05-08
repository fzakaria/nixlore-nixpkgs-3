From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No DNS until restarting firefox
Date: Fri, 08 May 2020 16:19:35 +0000
Message-ID: <87221.c625894429@nixpkgs.nixlore.dev>
In-Reply-To: <87221@nixpkgs.nixlore.dev>
References: <87221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87221#issuecomment-625894429
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the log it seems that Firefox is starting even before some network stuff hasn't started up yet.  Perhaps it should just work even without waiting, but I can't immediately see what's the matter.
