From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.3p1 -> 6.6.4p1
Date: Mon, 24 Feb 2020 23:28:05 +0000
Message-ID: <80978.c590601109@nixpkgs.nixlore.dev>
In-Reply-To: <80978@nixpkgs.nixlore.dev>
References: <80978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80978#issuecomment-590601109
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing discussion on #80993 

As for 19.09, I've looked quickly, and https://github.com/OpenSMTPD/OpenSMTPD/commit/b8a9e92fee36abd95b08a49d7487f81035f9d5fa looks like the most likely culprit to me, though [all commits from today](https://github.com/OpenSMTPD/OpenSMTPD/commits/portable) will probably be needed to get something that actually works, given how they look from a cursory glance.

Unfortunately, I won't be able to look more into it before two or three days have elapsed, but I would guess that backporting this series of commits would probably work, though I clearly haven't looked enough into it to be confident that it would actually solve the issue -- my question on opensmtpd's IRC is also yet without answer, and I'll try to report the answer here should one arise before 2-3 days, though I'm not sure I'll have access to a computer before then.
