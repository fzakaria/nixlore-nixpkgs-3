From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electrum 2.0.2
Date: Mon, 16 Mar 2015 11:50:50 +0000
Message-ID: <6789.c81602287@nixpkgs.nixlore.dev>
In-Reply-To: <6789@nixpkgs.nixlore.dev>
References: <6789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6789#issuecomment-81602287
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the pypy build of pyasn1-modules appears to have fixed the problem. The travis failure is now due to  the log length exceeding the 4mb limit.
