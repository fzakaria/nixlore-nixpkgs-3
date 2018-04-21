From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy for outdated packages
Date: Sat, 21 Apr 2018 10:39:14 +0000
Message-ID: <39282.c383284299@nixpkgs.nixlore.dev>
In-Reply-To: <39282@nixpkgs.nixlore.dev>
References: <39282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39282#issuecomment-383284299
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest an outdated repo, where those packages get transferred automatically once broken on Hydra and untouched afterwards for a specific period of time.

I  would prefer to mark defective packages as broken by setting `meta.broken = true;` instead of a separate repo. But I don't think this should be an automated process.
