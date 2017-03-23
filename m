From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser WebEngine backend has SSL errors on Google domains
Date: Thu, 23 Mar 2017 11:54:10 +0000
Message-ID: <23987.c288695524@nixpkgs.nixlore.dev>
In-Reply-To: <23987@nixpkgs.nixlore.dev>
References: <23987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23987#issuecomment-288695524
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, I _was_ sleepy -- cherry-picked but not pushed. Done now.

EDIT: they all are needed anyway -- changes to `nss` and `srtp` are so that QtWebEngine finds them properly.
