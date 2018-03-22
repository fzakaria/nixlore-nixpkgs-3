From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: broken build
Date: Thu, 22 Mar 2018 12:24:44 +0000
Message-ID: <37619.c375285742@nixpkgs.nixlore.dev>
In-Reply-To: <37619@nixpkgs.nixlore.dev>
References: <37619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37619#issuecomment-375285742
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman yes, it is `poppler` update that dropped `UTF8.h` and there is an upstream `libreoffice-still` update and I have started doing something to bump LibreOffice in Nixpkgs.
