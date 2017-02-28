From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE help pages broken
Date: Tue, 28 Feb 2017 15:42:13 +0000
Message-ID: <23201.c283074572@nixpkgs.nixlore.dev>
In-Reply-To: <23201@nixpkgs.nixlore.dev>
References: <23201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23201#issuecomment-283074572
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whitespace is illegal inside XML tags, so that is surely the problem. I don't yet know how it got there.
