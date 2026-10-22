From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Thu, 22 Oct 2026 10:17:49 +0000
Message-ID: <573087.c6338354330@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6338354330
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022101749.nd8loPRmyv49Yp17XXjdiv5wQiEjl6LY0tsHdsJxZnk@z>

Thanks for testing. Yes, that's the CEF 151 issue: it needs ≥152. It works on 154 (#571896 is adding the bump), so I've marked this as draft until that lands. I'll also move to 2.1.1.
