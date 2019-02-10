From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing hyper links to wpa_supplicant.conf(5) in manual
Date: Sun, 10 Feb 2019 13:17:17 +0000
Message-ID: <55505.c462132065@nixpkgs.nixlore.dev>
In-Reply-To: <55505@nixpkgs.nixlore.dev>
References: <55505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55505#issuecomment-462132065
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are references to man pages so there can't easily be a hyperlink. I made a PR that makes sure these are referenced to using `<citerefentry>`, though. So that they at least carry some semantic meaning.
