From: "solatis" <solatis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers input incorrectly processed when 127.0.0.1 is one of the nameservers
Date: Thu, 27 Nov 2014 00:51:58 +0000
Message-ID: <4376.c64731670@nixpkgs.nixlore.dev>
In-Reply-To: <4376@nixpkgs.nixlore.dev>
References: <4376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4376#issuecomment-64731670
X-GitHub-Login: solatis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a weird design choice. I will go the political route and open an issue at resolvconf, to find out what their rationale is -- if I define nameservers in addition to 127.0.0.1, I want my additional nameservers dammit. :)

Thanks for figuring this out @wkennington
