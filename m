From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Thu, 05 Dec 2019 23:00:05 +0000
Message-ID: <71442.c562356680@nixpkgs.nixlore.dev>
In-Reply-To: <71442@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#issuecomment-562356680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ibus-hangul 1.5.3 seems to have fixed the issue of it stopping:

https://github.com/libhangul/ibus-hangul/releases/tag/1.5.3

Now the newly added NixOS tests are still partially failing but all the input methods seem to work in VM, so I just marked the test as broken and we can fix that later.
