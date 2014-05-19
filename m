From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su inside tmux window: pam_authenticate: Error in service module
Date: Mon, 19 May 2014 07:36:45 +0000
Message-ID: <2686.c43473425@nixpkgs.nixlore.dev>
In-Reply-To: <2686@nixpkgs.nixlore.dev>
References: <2686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2686#issuecomment-43473425
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Thanks for the reply. Did you try with `su`, not `sudo` ? I'm going to configure `sudo` and see if it also happens.
Note that in my pam configuration I've added pam_wheel and pam_tally.
