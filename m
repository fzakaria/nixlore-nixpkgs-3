From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: no separate output for tkinter but build interpreter twice
Date: Sun, 16 Oct 2016 21:58:48 +0000
Message-ID: <19594.c254078118@nixpkgs.nixlore.dev>
In-Reply-To: <19594@nixpkgs.nixlore.dev>
References: <19594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19594#issuecomment-254078118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct

On Oct 16, 2016 11:43 PM, "Daniel Peebles" notifications@github.com wrote:

> @FRidh https://github.com/FRidh just to make sure I understand this
> properly, the old pythonFull boils down to python.withPackages (p: [
> p.tkinter ]) after this, right?
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19594#issuecomment-254077234, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/ACB87w207AsWrW4LaUbTclDO5Dj0EgTiks5q0ppngaJpZM4KX9ba
> .
