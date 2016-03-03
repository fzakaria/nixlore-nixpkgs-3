From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice depends on kdelibs by default.
Date: Thu, 03 Mar 2016 18:34:16 +0000
Message-ID: <13651.c191902118@nixpkgs.nixlore.dev>
In-Reply-To: <13651@nixpkgs.nixlore.dev>
References: <13651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13651#issuecomment-191902118
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the "KDE integration" consists mainly in providing a Qt/KDE "File open" dialog, which we can probably live without. In fact, it has been known to malfunction if Libreoffice's KDE version is different from the system KDE version.

So disabling this sounds like a good idea.
