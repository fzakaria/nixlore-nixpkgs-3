From: "ilyamiro" <ilyamiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] ski: init at 0.7.17
Date: Sun, 06 Dec 2026 19:45:41 +0000
Message-ID: <581531.c7463678958@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531#issuecomment-7463678958
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206194541.vOllfY1DgBY3yLmv6zBJcNpTw384fgI8gNQmK_ieXLw@z>

Thanks for catching this. The test was flaky under load and is fixed in 0.7.7, which this PR now packages. Could you give it another try?
