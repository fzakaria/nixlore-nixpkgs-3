From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Fri, 29 May 2020 13:38:59 +0000
Message-ID: <88012.c635977646@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#issuecomment-635977646
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puzzlewolf I'm not much used with Git, so I tried to squash and rename my commits using `git rebase -i`, I hope I did the right thing ...
And for all the `sed`s, I think it is better to replace elements in the default config so that is works with NixOS instead of copying it and changing elements. This shows what we actually replace in the default config, and should be easier to maintain if the default config changes.
EDIT : and as you see, I fixed what you reviewed, thanks for that !
