From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 19:29:17 +0000
Message-ID: <6883.c84433349@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84433349
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are suggesting that we manually remove all the KDE4 packages from kdeApps, then manually add them all back when they become available in KDE5. 

Nah, that was just an idea. I think it's all right to just do it for kdelibs. And maybe some other library in the future if it solves a problem. I'm fine with having KDE4 apps in kdeApps while they're being released.

> I don't understand this comment. Who is rewriting what?

This is in relation to my Option 1, manually writing derivations for KDE4 dependencies of kdeApps KDE4 apps that are not released as part of kdeApps. See what I had to do in my attempt of this option, https://github.com/ambrop72/nixpkgs/commit/8d057da664a0dd87cc4955c83a84dee96069bd75 .

> Yes, I agree updating kdelibs won't break anything. As we speak, I am updating kde4 so there will only be one version of kdelibs on the system. But, I don't need to (and I'm not going to) remove anything from kdeApps to do this.

Ah, we are on the same page then :) I already made a pull request, in case you missed it. https://github.com/NixOS/nixpkgs/pull/6904
