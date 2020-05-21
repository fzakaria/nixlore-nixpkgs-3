From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: patch-2.7.6: 1 advisory
Date: Thu, 21 May 2020 21:06:27 +0000
Message-ID: <88377.c632345993@nixpkgs.nixlore.dev>
In-Reply-To: <88377@nixpkgs.nixlore.dev>
References: <88377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88377#issuecomment-632345993
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bugreport: https://savannah.gnu.org/bugs/index.php?56683. FWIW, Suse considers the the severity of this bug ["low"](https://www.suse.com/de-de/security/cve/CVE-2019-20633/).

Our `gnupatch` package doesn't have a maintainer, unsure who to ping :/ @chkno? You have the most recent commit there :)
