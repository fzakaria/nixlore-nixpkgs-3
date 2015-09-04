From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 12:51:46 +0000
Message-ID: <9656.c137727998@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137727998
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti yes, and that it should be enough to warn the user instead of exiting if it's not able to set the OOM adj.
