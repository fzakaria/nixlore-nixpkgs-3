From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus is broken on Xfce
Date: Fri, 21 Oct 2016 12:28:04 +0000
Message-ID: <19750.c255366517@nixpkgs.nixlore.dev>
In-Reply-To: <19750@nixpkgs.nixlore.dev>
References: <19750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19750#issuecomment-255366517
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I did jump from a (pretty old) previous channel -- adfcc2d9531e78bf6a9e3b56e2f4fc873cb3d87b, so there might be many things involved. Maybe I'll do a bisect if I come up with a clever automated test for this.

EDIT: I read your message incorrectly, I assumed that you mean "commit with the bug is much later than the security update" (and in meantime other dbus-related things were touched). Doesn't make bisect a bad idea though, but first I'll try on current master.
