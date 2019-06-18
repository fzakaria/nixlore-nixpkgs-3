From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Merge pull request #63447 from jtojnar/sublime-cleanup
Date: Tue, 18 Jun 2019 22:02:58 +0000
Message-ID: <63447.c503329058@nixpkgs.nixlore.dev>
In-Reply-To: <63447@nixpkgs.nixlore.dev>
References: <63447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63447#issuecomment-503329058
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, sublime switched to posix_spawnp so we still need the patch.

Ack. I mainly asked because I didn't test the `pkexec` case on my PR as mentioned there and I wanted to ensure that this is still relevant then :)

The patch itself seems fine, I'd test my branch with this PR (or master if this gets merged before I get to testing :D) by the end of the week.
