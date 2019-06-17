From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] darwin-frameworks: remove CF references
Date: Mon, 17 Jun 2019 22:47:02 +0000
Message-ID: <63381.c502878731@nixpkgs.nixlore.dev>
In-Reply-To: <63381@nixpkgs.nixlore.dev>
References: <63381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63381#issuecomment-502878731
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's an advantage to have cf-private except for the hook, which can be moved. Now that we use the swift corelibs it's a weird hybrid of the sdk and swift headers while still linking against the system libs anyway.
