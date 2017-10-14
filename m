From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] profanity: enable python and gpg support, parallel builds and enforcement of enabled features
Date: Sat, 14 Oct 2017 09:11:39 +0000
Message-ID: <30366.c336622129@nixpkgs.nixlore.dev>
In-Reply-To: <30366@nixpkgs.nixlore.dev>
References: <30366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30366#issuecomment-336622129
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhh, it seems that it doesn't compile with the tray icon feature flag (so the last commit actually catches the problem, until now it just wasn't compiled in). Can someone on MacOS have a look whether tray support works on that platform or needs to be disabled?
