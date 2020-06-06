From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.4p1 -> 6.7.0p1
Date: Sat, 06 Jun 2020 14:21:10 +0000
Message-ID: <88640.c640068481@nixpkgs.nixlore.dev>
In-Reply-To: <88640@nixpkgs.nixlore.dev>
References: <88640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88640#issuecomment-640068481
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm… that looks weird, it wasn't in the release notes, and making it setgid smtpq sounds like it'd allow every user on the system to run it, which we definitely don't want to do. I've just asked on the opensmtpd IRC whether that's expected as well as the correct way forward on this matter :)
