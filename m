From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sun, 31 Dec 2017 10:13:52 +0000
Message-ID: <33148.c354595917@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#issuecomment-354595917
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that "pure shell" should produce the same behavior for anyone given similar inputs, right? 

Right. Except I think it still sources ~/.bashrc or something that is impure. (I think there is a bug about it but I didn't find it.)

Yes, LD_LIBRARY_PATH is an example of a variable that can mess up a lot (at runtime).

Btw, I tested this on two another NixOS 17.09 system of mine, one running KDE the other GNOME. No problem. So I must have some kind of impurity on my main system that I must find myself :-/
