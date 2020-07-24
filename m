From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Fri, 24 Jul 2020 11:52:58 +0000
Message-ID: <60900.c663502243@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-663502243
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked this down to 15d761a525a025de0680b62e8ab79a9d183f313d from @flokli

However wantedBy should only trigger the target and not wait for it, no?
