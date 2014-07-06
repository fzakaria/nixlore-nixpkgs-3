From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Sun, 06 Jul 2014 08:17:02 +0000
Message-ID: <2799.c48105789@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48105789
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd avoid such magic. Rather report to the user that adobe flash can't be
used with chromium, but there is pepper.

On Sun, Jul 6, 2014 at 8:28 AM, wmertens notifications@github.com wrote:

> In fact, we could change the chromium wrapper to translate a request for
> flash into the pepper plugin, and remove the NPAPI plugins.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48104204.

## 

www.debian.org - The Universal Operating System
