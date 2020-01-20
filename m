From: "xdbob" <xdbob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: add patch to allow setting session
Date: Mon, 20 Jan 2020 10:32:50 +0000
Message-ID: <78059.c576210912@nixpkgs.nixlore.dev>
In-Reply-To: <78059@nixpkgs.nixlore.dev>
References: <78059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78059#issuecomment-576210912
X-GitHub-Login: xdbob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I don't want to be a d*ck but could you at least mention where the code is comming from in the commit message ? It would be greatly appreciated :)

As for `GRAPHICAL_SESSION_ID` it was meant *not* to be `XDG_SESSION_ID` since each session has a session id, it was meant to be the session id tied to the `graphical-session.target` and imported by whoever would bring the target up
