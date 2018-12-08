From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Sat, 08 Dec 2018 11:30:17 +0000
Message-ID: <46139.c445452384@nixpkgs.nixlore.dev>
In-Reply-To: <46139@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#issuecomment-445452384
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) @CMCDragonkai I personally prefer your first option, though I haven't checked whether it actually corresponded to @FRidh's request. The advantage of it over your second option is that you avoid loading one useless file in memory, a priori.

Actually, I think you may even get rid of the `sed` by wrapping directly the python executable and providing it default arguments set to pointing to the script.
