From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop suspends again incorrectly after opening the lid
Date: Mon, 26 Sep 2016 17:46:34 +0000
Message-ID: <18981.c249643077@nixpkgs.nixlore.dev>
In-Reply-To: <18981@nixpkgs.nixlore.dev>
References: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981#issuecomment-249643077
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  you were probably talking about `udevadm monitor` 
I think that handling of lidswitch by logind may be new in 16.09.
@mikael-andersson do you have any other software installed that could case the suspend? `acpid` for example? Which desktop environment do you use?
