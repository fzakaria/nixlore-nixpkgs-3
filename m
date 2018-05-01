From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --upgrade goes to tty1
Date: Tue, 01 May 2018 05:57:04 +0000
Message-ID: <39791.c385605479@nixpkgs.nixlore.dev>
In-Reply-To: <39791@nixpkgs.nixlore.dev>
References: <39791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39791#issuecomment-385605479
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason that you have both those session variable settings, but `defaultLocale = "en_US.UTF-8";`? Regardless, it's odd because all locales should be supported by default.

I don't think the main issue is related to the locale though. Is there anything in the journal that might explain why X (I'm assuming you're using it?) stops?
