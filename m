From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Sun, 16 Oct 2016 10:18:09 +0000
Message-ID: <19309.c254038584@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-254038584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am actually thinking of getting rid of the tkinter output again, and just
build without tkinter by default, and then build once with tkinter and copy
the tkinter module in another derivation. Then we can get rid of
pythonSmall.

On Oct 16, 2016 10:00 AM, "Vladimír Čunát" notifications@github.com wrote:

> @copumpkin https://github.com/copumpkin: I think that should be solved
> by using pythonSmall for bootstrapping, as that one is without X, tcl and
> tk.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-254033224, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/ACB872EUsaiKFngXWl_w_-ylPl14we98ks5q0dmJgaJpZM4KQTvy
> .
