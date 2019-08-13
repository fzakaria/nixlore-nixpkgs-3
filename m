From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Steam:_unable_to_input_umlauts_and_=E2=82=AC?=
Date: Tue, 13 Aug 2019 23:43:50 +0000
Message-ID: <63832.c521049498@nixpkgs.nixlore.dev>
In-Reply-To: <63832@nixpkgs.nixlore.dev>
References: <63832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63832#issuecomment-521049498
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the information. As a workaround, I was able to start Torchlight 2 setting Launch options for the game to
```
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive %command%
```
