From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Sat, 25 Mar 2017 11:30:03 +0000
Message-ID: <23518.c289206187@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-289206187
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar  Yes, please share it :-).

Have you tried `xdg-settings get default-web-browser` and `xdg-mime query default x-scheme-handler/https` ? Strace also helps to track what files are really edited.

Also, note that chromium does not always ask to be the default browser. You neet to go into the options and check there the default status.
