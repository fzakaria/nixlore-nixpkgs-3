From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Sat, 17 Feb 2018 00:15:34 +0000
Message-ID: <35005.c366395327@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366395327
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status report: pressureaudio packaged, rebuilding the firefoxes.

@7c6f434c writes:

> I think that the fact that Mozilla supports _only_ PA, and we switched on official branding (with a promise not to patch Firefox beyond recognition) is unfortunately a reason enough to have PA available to Firefox by default, if enabled in the system.

With pressureaudio the default firefox expression will compile the vanilla firefox with the default options. 
I fail to see how Mozilla can reason against such a thing.
"You have to link against the PA implementation by Poettering in officially branded Firefox, nonbackdoored code is not allowed." ?
Ahaha.
