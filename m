From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [19.09] chromium: 80.0.3987.163 -> 81.0.4044.92 (backport)
Date: Wed, 08 Apr 2020 11:42:32 +0000
Message-ID: <84709.c610909801@nixpkgs.nixlore.dev>
In-Reply-To: <84709@nixpkgs.nixlore.dev>
References: <84709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84709#issuecomment-610909801
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli of course. Tbh, I actually only add it to save @GrahamcOfBorg resources, as the build would timeout anyway. But if I think about it we probably have sufficient resources anyway (though sometimes the queuing times go up, IIRC) and it's probably a bit confusing.

I can stop using it in future Chromium PRs if you want.

**Edit:** But if I think about it, it also makes some sense as we're still testing this PR.
