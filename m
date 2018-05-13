From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] graylog: 2.4.3 -> 2.4.4
Date: Sun, 13 May 2018 18:51:11 +0000
Message-ID: <40450.c388647773@nixpkgs.nixlore.dev>
In-Reply-To: <40450@nixpkgs.nixlore.dev>
References: <40450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40450#issuecomment-388647773
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package depends on a JRE. If the one available on aarch64 is unfree, what can we do?
The alternative is a missing runtime dependency on all platforms.
