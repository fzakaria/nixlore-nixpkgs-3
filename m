From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Wed, 12 Feb 2020 11:42:32 +0000
Message-ID: <79707.c585166861@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-585166861
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also getting the same problem, ktorrent and yakuake are also reporting the same issue where they cannot find the desktop component (i.e. yakuake cannot find konsole).

Also ktorrent is unable to find the plasma theme

@ttuegel Clearing the `ksycoca5` cache had zero effect, here is my configuration https://gist.github.com/mdedetrich/e28c49be1356d0894b86c8b0987b397b
