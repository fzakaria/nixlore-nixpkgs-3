From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggl: init at 7.4.45
Date: Sun, 11 Jun 2017 11:48:16 +0000
Message-ID: <26510.c307624212@nixpkgs.nixlore.dev>
In-Reply-To: <26510@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510#issuecomment-307624212
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem qt related, but it seems to ship its own openssl library

```
cp: cannot stat 'third_party/openssl/*so*': No such file or directory
```
