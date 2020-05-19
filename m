From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Tue, 19 May 2020 17:07:49 +0000
Message-ID: <88136.c630955468@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-630955468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say that having a newer `youtube-dl` might be more important to users rather than the leakage. We also do not bundle make with a c compiler from the same reason.
