From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-libre: init
Date: Thu, 30 Aug 2018 14:22:38 +0000
Message-ID: <45411.c417337540@nixpkgs.nixlore.dev>
In-Reply-To: <45411@nixpkgs.nixlore.dev>
References: <45411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45411#issuecomment-417337540
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux-libre patches have the same license as the kernel (GPL2), so the licensing situation regarding modules doesn't change by appying them.  But I agree that users of linux-libre probably don't  *want* to use non-gpl modules, so not building them on Hydra makes sense.
