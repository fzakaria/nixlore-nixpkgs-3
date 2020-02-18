From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Writes stall using LUKS on Atom 3xxx Processor
Date: Tue, 18 Feb 2020 21:11:36 +0000
Message-ID: <40282.c587855869@nixpkgs.nixlore.dev>
In-Reply-To: <40282@nixpkgs.nixlore.dev>
References: <40282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40282#issuecomment-587855869
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update: 

* The possible root cause for this issue (QAT-3350) is according to the [release documentation](https://01.org/sites/default/files/downloads//336211-qatrelnotes-013.pdf) still a known issue in the today (18. February 2020) released  QAT1.7.L.4.8.0-00005.
* [The possibly related bug on the Red Hat bugtracker](https://bugzilla.redhat.com/show_bug.cgi?id=1522962) was closed due to inactivity. Georg Sauthoff who initially reported this lost interest:
> Since I don't really need this QAT feature I simply disabled it in the BIOS at some point and I don't waste any more time on this issue.
