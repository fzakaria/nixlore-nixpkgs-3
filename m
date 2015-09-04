From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 09:47:16 +0000
Message-ID: <9656.c137692298@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137692298
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it just doesn't make sense for a screen lock to disable OOM killer. Disabling OOM killer only makes sense for processes such as sshd.
