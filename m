From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Sun, 23 Feb 2020 12:00:35 +0000
Message-ID: <80871.c590061305@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590061305
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen any boot time increase, but shutdown seems to be waiting about 20 seconds for `rngd` on my laptop.
