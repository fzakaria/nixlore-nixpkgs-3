From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken
Date: Fri, 10 Apr 2020 12:23:55 +0000
Message-ID: <84488.c612006799@nixpkgs.nixlore.dev>
In-Reply-To: <84488@nixpkgs.nixlore.dev>
References: <84488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84488#issuecomment-612006799
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I get this error when $DISPLAY is unset… But maybe you have some Qt things in your profile that conflict. Does this break in the same way from a fresh user that has access to the X display?
