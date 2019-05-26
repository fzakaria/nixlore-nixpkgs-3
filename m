From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi blanks display after a few minutes idle
Date: Sun, 26 May 2019 10:36:16 +0000
Message-ID: <61719.c495987779@nixpkgs.nixlore.dev>
In-Reply-To: <61719@nixpkgs.nixlore.dev>
References: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719#issuecomment-495987779
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well technically we could close this bug I guess but wouldn't you keep it open till such a PR was accepted?

But then we need a new bug for the not registered (to wake up) controller behavior, right?

How would you do include that code? disable power management completely in kodi generally? or give a boolean toggle for it? If you disable it hard coded then I guess this bug could be closed. I just wonder if some people could prefer the current behavior with the blanking?

Well I don't need it and till somebody finds a fix for the controller thing and wants that behavior it's probably better to deactivate the blanking (at least as default)
