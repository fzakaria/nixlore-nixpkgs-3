From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice `.desktop` files not installed in user environment
Date: Mon, 30 Apr 2018 08:18:59 +0000
Message-ID: <34806.c385336861@nixpkgs.nixlore.dev>
In-Reply-To: <34806@nixpkgs.nixlore.dev>
References: <34806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34806#issuecomment-385336861
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar You are right.

But this should be fix in the actual Libreoffice expression and not in the cheap-to-change wrapper… Sigh. I think it is time to update LO anyway, and I don't want to change the icon handling separately myself, but I also don't think I will even start looking at doing the update before end of the week (Thursday?). If anyone wants to either update the regular expression to `libreoffice(dev)?` and test this, or update LibreOffice, or both — please push it if it builds and starts (if you have push access) or ping me in the PR otherwise.
