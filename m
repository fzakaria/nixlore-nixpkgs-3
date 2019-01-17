From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-base: ODBC is broken
Date: Thu, 17 Jan 2019 16:03:46 +0000
Message-ID: <54100.c455226946@nixpkgs.nixlore.dev>
In-Reply-To: <54100@nixpkgs.nixlore.dev>
References: <54100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54100#issuecomment-455226946
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that there are no `ENOENT` at all (from `execve` or something); a search shows that ODBC error messages are not always straightforward, though…
