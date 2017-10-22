From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 61.0.3163.100 -> 62.0.3202.62
Date: Sun, 22 Oct 2017 19:39:23 +0000
Message-ID: <30603.c338503386@nixpkgs.nixlore.dev>
In-Reply-To: <30603@nixpkgs.nixlore.dev>
References: <30603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30603#issuecomment-338503386
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've disabled using system harfbuzz for dev version for now. I don't have time to wait for it to be built to finish right now though, but it passed main pain points there.

@bendlas Can you also cherry-pick these commits to release-17.09? I'd love to finally see new Chrome on my system (it's funny how to upgrade Chrome in pkgs one has to fight with weirdness of Chromium builds).
