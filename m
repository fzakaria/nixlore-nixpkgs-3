From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sat, 10 Nov 2018 12:45:23 +0000
Message-ID: <46020.c437581429@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-437581429
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you're probably right. We're most likely already violating the assumptions made by meson when we're moving the stuff added by `ld-wrapper` to the start. So I don't really have any problems with going with the current solution. Just saw that you've already pushed the fix to the the gnome branch :+1:
