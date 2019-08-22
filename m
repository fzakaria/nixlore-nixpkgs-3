From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 22 Aug 2019 09:29:25 +0000
Message-ID: <65480.c523827080@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#issuecomment-523827080
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Things - including cpp-utilities - are actually supposed to build for MacOS. For cpp-utilities you need `-DUSE_STANDARD_FILESYSTEM:BOOL=OFF` and `-DENABLE_THREAD_LOCAL:BOOL=OFF`. But like I said, it makes only sense to have this for MacOS with the upcoming release.

> I don't have a Mac to test

Me neither. So my level of support for this is also quite low.
