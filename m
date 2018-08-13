From: "vmchale" <vmchale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ats-pkg init at 3.2.1.8
Date: Mon, 13 Aug 2018 20:02:31 +0000
Message-ID: <44887.c412644930@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887#issuecomment-412644930
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the build of `language-ats` failed because I uploaded a package that did not include all the required test data. Any version of `language-ats` later than 1.7.0.1 should work I believe.
