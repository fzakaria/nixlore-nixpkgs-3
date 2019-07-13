From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-box-editor: init at unstable-2019-07-12
Date: Sat, 13 Jul 2019 20:40:56 +0000
Message-ID: <64677.c511152161@nixpkgs.nixlore.dev>
In-Reply-To: <64677@nixpkgs.nixlore.dev>
References: <64677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64677#issuecomment-511152161
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have any nice way of testing darwin. This was the error `cp: -r not specified; omitting directory 'release/qt-box-editor-1.12rc1.app'`. I have been using `cp` in the linux build since for some reason the binary is not being put in `bin` for the installPhase automatically. Do you know why this is?
