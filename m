From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 19:22:17 +0000
Message-ID: <25838.c302202821@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302202821
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had it in my profile, but system wide should working the same following the logic. Also just using ~/.gtkrc-2.0 was enough. You also have to really kill chromium. It tends to leave running background processes.
