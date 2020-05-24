From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running 'GNOME on XOrg' doesn't start Gnome
Date: Sun, 24 May 2020 05:25:31 +0000
Message-ID: <87858.c633181733@nixpkgs.nixlore.dev>
In-Reply-To: <87858@nixpkgs.nixlore.dev>
References: <87858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87858#issuecomment-633181733
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `rm .Xauthority .xs* .cache/ .compose-cache/ -rf` fixed the issue.
