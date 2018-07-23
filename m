From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Mon, 23 Jul 2018 10:12:49 +0000
Message-ID: <43853.c407008489@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-407008489
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe giving up on 32-bit is OK

Yes that's what I meant by getting this merged as-is. 32 bit builds are still disabled, I just added a comment in case somebody with a  32 bit system wants to figure it out.

> any ideas about the master-changes-induced failures.

Which failures? I'm not sure why @Mic92 merged master (merge conflict?). In case you're talking about the ofBorg failure, that seems to be a timeout. 

(I wish ofBorg would allow me to get a raw dump of the log.)
