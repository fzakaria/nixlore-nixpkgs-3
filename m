From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4: build with clang on i686 to fix Skype
Date: Sun, 03 Apr 2016 15:31:28 +0000
Message-ID: <14339.c204995630@nixpkgs.nixlore.dev>
In-Reply-To: <14339@nixpkgs.nixlore.dev>
References: <14339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14339#issuecomment-204995630
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting data point -- I've just now tried to build Skype with GCC but using old ABI -- it still segfaults. So for whatever reason Skype really needs Clang-built Qt.

EDIT: I meant "build Qt and run Skype with it".
