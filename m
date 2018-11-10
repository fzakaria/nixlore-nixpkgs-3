From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Sat, 10 Nov 2018 14:18:09 +0000
Message-ID: <49499.c437586991@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-437586991
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>How would I test the deepin desktop?

I have been adding the basic packages for the desktop. Next one should be `startdde` and a NixOS module. Then we can starting testing the desktop. Some individual applications like the deepin terminal can be tested partially without the desktop running.

I suppose that not many people would be interested in deepin initially. For that reason I thought that it would be easier for me to add the packages gradually to the repository, instead of accumulating a lot of commits in a single and big pull request, which would also be difficult to review later.
