From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt56: purge all refrences to gtk, solves all of the theme problems
Date: Mon, 08 Aug 2016 07:16:09 +0000
Message-ID: <17370.c238158841@nixpkgs.nixlore.dev>
In-Reply-To: <17370@nixpkgs.nixlore.dev>
References: <17370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17370#issuecomment-238158841
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, do I understand correctly that this leaves us with no way to use GTK themes in Qt at all? I think it was working for me before when I've installed `qt5.qtbase.gtk` -- maybe we can patch Qt to skip trying to use GTK when whatever it needs from `qt5.qtbase.gtk` is not found?
