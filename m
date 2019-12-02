From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact is crashing on startup with message "KSycoca unavailable."
Date: Mon, 02 Dec 2019 11:36:14 +0000
Message-ID: <72681.c560358910@nixpkgs.nixlore.dev>
In-Reply-To: <72681@nixpkgs.nixlore.dev>
References: <72681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72681#issuecomment-560358910
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the not found hash changed to `ksycoca5_de_qSpwQHE9dCwY6U8dGFq5WZ6eZCM=`

No, this missing file is not relevant to the problem you experience. When this file is not found, `kbuildsycoca5` should run automatically. I think Kontact cannot find `kbuildsycoca5`; that is when it crashes. I don't know why it cannot find `kbuildsycoca5`, I can see it there in the dependency graph. :thinking:
