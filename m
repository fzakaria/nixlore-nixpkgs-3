From: "rohan879" <rohan879@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-ide: init at 1.4.326
Date: Mon, 23 Nov 2026 05:14:25 +0000
Message-ID: <585502.c7092233599@nixpkgs.nixlore.dev>
In-Reply-To: <585502@nixpkgs.nixlore.dev>
References: <585502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585502#issuecomment-7092233599
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123051425.e-WA6kCkII4G2bdWo74GqRG5UtMgzRoDbr9tgMIMl1E@z>

Updated to 1.4.269. Newer releases bundle a dictation engine that needs vulkan-loader, and koffi now ships a musl build that autoPatchelf has to skip, so I added both.
