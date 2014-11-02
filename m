From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql and mariadb are bloated, probably due to static linking
Date: Sun, 02 Nov 2014 00:24:57 +0000
Message-ID: <172.c61389136@nixpkgs.nixlore.dev>
In-Reply-To: <172@nixpkgs.nixlore.dev>
References: <172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172#issuecomment-61389136
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a side note, mysql is such big also on other distros. Another thing is that binaries are not stripped for some reason, though stripping saves very little disk space (e.g. 3.2m instead of 3.3m for the mysql executable).
