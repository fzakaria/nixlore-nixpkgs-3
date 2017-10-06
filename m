From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Fri, 06 Oct 2017 12:28:19 +0000
Message-ID: <30022.c334740689@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-334740689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a bug in the extension, that in any sane system would crash the extension. That one should be possible to fix reasonably quickly.

There is also another bug in the GNOME Shell, that when extension would crash in a sane system, the Shell crashes as well. That one is probably a deeper architectural flaw, otherwise GNOME Shell developers would do something about it a long time ago. It should also be reported but I do not think it can be fixed it without re-engineering the GNOME Shell architecture.
