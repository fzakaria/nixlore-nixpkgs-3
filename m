From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Mon, 20 Mar 2017 16:01:35 +0000
Message-ID: <23474.c287806522@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287806522
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Quick question: why do you use `import` for calling Qt instead of `callPackage`? I ask because I need to add several arguments and wonder if I can just use `callPackage` instead.
