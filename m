From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: 7.2.4 -> 7.3.0
Date: Tue, 24 Sep 2019 05:52:13 +0000
Message-ID: <69202.c534400593@nixpkgs.nixlore.dev>
In-Reply-To: <69202@nixpkgs.nixlore.dev>
References: <69202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69202#issuecomment-534400593
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also try to connect with openssl:

```
$ openssl s_client -servername mail.mbosch.me -connect mail.mbosch.me:993
...
read R BLOCK
* OK [CAPABILITY IMAP4rev1 SASL-IR LOGIN-REFERRALS ID ENABLE IDLE LITERAL+ AUTH=PLAIN AUTH=LOGIN] Dovecot ready.
```
