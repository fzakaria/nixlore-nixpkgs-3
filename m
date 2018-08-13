From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Mon, 13 Aug 2018 19:54:16 +0000
Message-ID: <41782.c412642586@nixpkgs.nixlore.dev>
In-Reply-To: <41782@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#issuecomment-412642586
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, sorry for the delay here. What is the most appropriate way to do this?

I see other kernel expressions using `extraMeta.hydraPlatforms = [  ];` and `extraMeta.hydraPlatforms = [ "armv7l-linux" ];`. Would one of these do the trick?
