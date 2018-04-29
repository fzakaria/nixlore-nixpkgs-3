From: "Fire-Dragon-DoL" <Fire-Dragon-DoL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.11.1 shows black screen after login through sddm
Date: Sun, 29 Apr 2018 09:15:25 +0000
Message-ID: <30789.c385237284@nixpkgs.nixlore.dev>
In-Reply-To: <30789@nixpkgs.nixlore.dev>
References: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-385237284
X-GitHub-Login: Fire-Dragon-DoL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a script with `exit 1` in Pre-Startup (.config/plasma-workspace/env) it blocks the entire login process. 

Keep this as a note, took me a lot of hours to figure out.
