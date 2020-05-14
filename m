From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Thu, 14 May 2020 21:11:12 +0000
Message-ID: <85993.c628888733@nixpkgs.nixlore.dev>
In-Reply-To: <85993@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#issuecomment-628888733
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I know it's been a long time but this is still bothering me. Also, today I noticed `todoman` references `glibLocales` which is ~210Mb in size. Commit https://github.com/NixOS/nixpkgs/pull/85993/commits/2260aed8ada148975cca987c53e801c3514b998c in this PR fixes this.
