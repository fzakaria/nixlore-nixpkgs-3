From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdbg: init at 2.5.5
Date: Wed, 10 Feb 2016 20:36:57 +0000
Message-ID: <12915.c182573429@nixpkgs.nixlore.dev>
In-Reply-To: <12915@nixpkgs.nixlore.dev>
References: <12915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12915#issuecomment-182573429
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no wrappers for KDE 4. For the missing icons and mimetypes, you could wrap the program to set `XDG_DATA_DIRS` to point at the appropriate packages.
