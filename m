From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Tue, 07 Apr 2020 11:17:35 +0000
Message-ID: <83433.c610328203@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-610328203
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc @worldofpeace just to avoid some misunderstandings: the actual blocker was the backport PR (due it's security implications) and the license thing is something to be discussed, right? So, this is something that isn't blocking the release anymore and we could remove the blocker label now, right? (as far as I can tell after re-watching our discussion from last Friday).
