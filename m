From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Tue, 12 Feb 2019 21:11:59 +0000
Message-ID: <55584.c462936684@nixpkgs.nixlore.dev>
In-Reply-To: <55584@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#issuecomment-462936684
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any suggestions on how to quickly obtain a more minimal environment? Weirdly my desktop environment doesn't explicitly use any part of KDE but the relevant paths seem to have leaked in via some other way.

Admittedly I don't know. This seems to be somewhat KDE related, I tested `avidemux` (QT5 based), `firefox` and `dolphin` (at KDE application). The only breaking application was `dolphin`. But I assume that this can be fixed in #44047.

I'll test `rocs` to see if it works in my environment, but then I'd merge :)
