From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 66: php-7.2.17: 1 advisory
Date: Fri, 26 Apr 2019 22:58:14 +0000
Message-ID: <60108.c487226018@nixpkgs.nixlore.dev>
In-Reply-To: <60108@nixpkgs.nixlore.dev>
References: <60108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60108#issuecomment-487226018
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually fixed since 7.2.14 :
https://www.php.net/ChangeLog-7.php#7.2.14

> IMAP:
>    Fixed bug #77020 (null pointer dereference in imap_mail).

Debian confirms: https://security-tracker.debian.org/tracker/CVE-2018-19935 (see notes)
