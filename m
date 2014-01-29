From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure postgresql-9.3 with support for the ossp-uuid module
Date: Wed, 29 Jan 2014 10:20:17 +0000
Message-ID: <1621.c33571809@nixpkgs.nixlore.dev>
In-Reply-To: <1621@nixpkgs.nixlore.dev>
References: <1621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1621#issuecomment-33571809
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can download it from my site:

```
wget ftp://ftp.ossp.org/pkg/lib/uuid/uuid-1.6.2.tar.gz
--2014-01-29 11:17:36--  ftp://ftp.ossp.org/pkg/lib/uuid/uuid-1.6.2.tar.gz
           => ‘uuid-1.6.2.tar.gz’
Resolving ftp.ossp.org (ftp.ossp.org)... 194.97.152.152
Connecting to ftp.ossp.org (ftp.ossp.org)|194.97.152.152|:21... connected.
Logging in as anonymous ... Logged in!
==> SYST ... done.    ==> PWD ... done.
==> TYPE I ... done.  ==> CWD (1) /pkg/lib/uuid ... done.
==> SIZE uuid-1.6.2.tar.gz ... 397048
==> PASV ... done.    ==> RETR uuid-1.6.2.tar.gz ... done.
Length: 397048 (388K) (unauthoritative)

100%[======================================>] 397,048     1.33MB/s   in 0.3s   

2014-01-29 11:17:37 (1.33 MB/s) - ‘uuid-1.6.2.tar.gz’ saved [397048]
```
