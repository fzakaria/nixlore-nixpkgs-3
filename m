From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 15:39:51 +0000
Message-ID: <87914.c629817497@nixpkgs.nixlore.dev>
In-Reply-To: <87914@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#issuecomment-629817497
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project' output binary is named "Jamulus" by default. (uppercase J). [the documentation](https://github.com/corrados/jamulus/wiki/Installation-for-Linux#notes-for-geeks) mentions the option to set it to lowercase "jamulus" instead

> To use this file configure the software with qmake "CONFIG+=noupcasename" Jamulus.pro to make sure the output target name of this software is jamulus instead of Jamulus.

should we do that?
