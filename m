From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepim requires gnupg at runtime
Date: Mon, 04 Apr 2016 07:41:54 +0000
Message-ID: <5709.c205177155@nixpkgs.nixlore.dev>
In-Reply-To: <5709@nixpkgs.nixlore.dev>
References: <5709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5709#issuecomment-205177155
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KMail will crash when you _receive_ a signed mail and dont have gnupg installed. The user has no idea why the crash happens, so the average user cannot fix it. The user does not consciously choose to use gnpgp. KMail is hardcoded to use it when there is a signed mail.
 I'm a long time kmail user and it took me half an hour to figure out that installing gnupg would fix the issue. You get a mail and when you click on it, kmail crashes.
