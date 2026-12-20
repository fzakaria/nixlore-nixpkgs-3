From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms: 1.9.0 -> 1.9.1
Date: Sun, 20 Dec 2026 08:24:51 +0000
Message-ID: <599701.c7883328400@nixpkgs.nixlore.dev>
In-Reply-To: <599701@nixpkgs.nixlore.dev>
References: <599701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599701#issuecomment-7883328400
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220082451.otO8dFdmQPprVEaoMIy8sI-kgV0sdEZxiswOghfe-rI@z>

> I'm guessing the backported is just waiting on #602279 being backported. Or we could just adjust this pr accordingly so that it's backported

@ilyagr Yes, the automatic backport failed because https://github.com/NixOS/nixpkgs/pull/602279 isn't on the release branch yet. You can either wait for it to be merged and retry the backport (just add the label), or you can cherry-pick both bump commits and open a new BP PR.

Since @claes seems rather inactive, the second option would probably be faster.
