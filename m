From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus is broken on Xfce
Date: Fri, 21 Oct 2016 12:46:28 +0000
Message-ID: <19750.c255369305@nixpkgs.nixlore.dev>
In-Reply-To: <19750@nixpkgs.nixlore.dev>
References: <19750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19750#issuecomment-255369305
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that AFAIK `@/tmp/dbus-cyeuTtqrgQ` and `/tmp/dbus-cyeuTtqrgQ` are different - the `@` one works in an abstract namespace, it doesn't exist in the file system.

(Probably this trivia doesn't help solving the problem though ;))
