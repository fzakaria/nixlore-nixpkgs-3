From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu4c: fix #20954: icu_54_1 package does not compile
Date: Tue, 06 Dec 2016 22:17:42 +0000
Message-ID: <20955.c265290919@nixpkgs.nixlore.dev>
In-Reply-To: <20955@nixpkgs.nixlore.dev>
References: <20955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20955#issuecomment-265290919
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Whether keeping icu54 building is a good idea is another matter (last I looked it's known to be vulnerable). It's only used by the zoom.us client, however, so it doesn't make too much of a difference.
