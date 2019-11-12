From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Tue, 12 Nov 2019 02:52:07 +0000
Message-ID: <71442.c552710654@nixpkgs.nixlore.dev>
In-Reply-To: <71442@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#issuecomment-552710654
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually tested all the engines and they seem to work except for uniemoji and hangul.

Hopefully, the latest push fixes uniemoji (**edit:** it does) but hangul does not seem to print any errors so more debugging will be required.

Also we should try to write some tests.
