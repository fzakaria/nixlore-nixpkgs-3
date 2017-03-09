From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build
Date: Thu, 09 Mar 2017 12:02:12 +0000
Message-ID: <23662.c285333555@nixpkgs.nixlore.dev>
In-Reply-To: <23662@nixpkgs.nixlore.dev>
References: <23662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23662#issuecomment-285333555
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, our version Libreoffice Still (but not Fresh) seems to be incompatible with the freshest ICU (which in turn is a requirement for fresh Firefox). Maybe a bump to 5.2.6.2 will help, not sure yet
