From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: make updmap actually regenerate (#76826)
Date: Fri, 03 Jan 2020 16:47:41 +0000
Message-ID: <76867.c570628673@nixpkgs.nixlore.dev>
In-Reply-To: <76867@nixpkgs.nixlore.dev>
References: <76867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76867#issuecomment-570628673
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Ah, I see now: `--syncwithtrees` only updates the config files, prevents the map files from being generated. Just updated the pull request and checked that `texlive.combined.scheme-small`. (Sorry about the intermediate breakage.)
