From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 2.9.4 -> 3.0
Date: Thu, 14 Dec 2017 22:17:05 +0000
Message-ID: <32642.c351853075@nixpkgs.nixlore.dev>
In-Reply-To: <32642@nixpkgs.nixlore.dev>
References: <32642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32642#issuecomment-351853075
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, then I'll leave the original electrum as it is, though it is kind of poor ux to crash out-of-the-box if running directly from nixpkgs. Then again, it's simple enough to fix if you know how to ... @ttuegel I'm still a little unclear why it is that there were no problems of this kind with qt4? Simply a change in architecture between qt4 and 5?
