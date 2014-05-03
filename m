From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Sat, 03 May 2014 21:06:48 +0000
Message-ID: <2455.c42116452@nixpkgs.nixlore.dev>
In-Reply-To: <2455@nixpkgs.nixlore.dev>
References: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455#issuecomment-42116452
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree about unfree packages. For example, faac was stopping hydra
from building a lot of packages. Discovered that from the evaluation errors
and fixed that to make faac optional.

On Sat, May 3, 2014 at 10:59 PM, Vladimír Čunát notifications@github.comwrote:

> Yes, I agree that messages on Hydra for trying to evaluate
> unsupported/broken/unfree packages are really useless.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2455#issuecomment-42116301
> .

## 

www.debian.org - The Universal Operating System
