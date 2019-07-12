From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cyrus_imapd: init at 3.0.11
Date: Fri, 12 Jul 2019 00:45:07 +0000
Message-ID: <64616.c510702822@nixpkgs.nixlore.dev>
In-Reply-To: <64616@nixpkgs.nixlore.dev>
References: <64616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64616#issuecomment-510702822
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy why the WIP ? because of the perl issue : it can't find perl belonging to cyrus_imap or 3rd party plugins ? you might need to create an environment perl.withPackages ?
I am loosely interested in the software (mainly because of the JMAP implementation), I wonder if you plan to add a module (which could make testing the software easier)
