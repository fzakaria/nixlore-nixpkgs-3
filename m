From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build
Date: Tue, 14 Mar 2017 12:28:59 +0000
Message-ID: <23662.c286406359@nixpkgs.nixlore.dev>
In-Reply-To: <23662@nixpkgs.nixlore.dev>
References: <23662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23662#issuecomment-286406359
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just checked: my LibreOffice problem was a hard dependency on existence of a DBus session. Wasn't a requirement previously.

@ikervagyok any remaining issues or should this be closed?
