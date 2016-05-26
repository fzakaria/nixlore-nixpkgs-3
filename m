From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: expected function body after function declarator AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER in IOHIDDevice.h
Date: Thu, 26 May 2016 19:50:05 +0000
Message-ID: <13779.c221975371@nixpkgs.nixlore.dev>
In-Reply-To: <13779@nixpkgs.nixlore.dev>
References: <13779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13779#issuecomment-221975371
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we, as a temporary fix, just build everything with a 10.9 set of SDKs, rather than updating some to 10.11 and leaving others at 10.9?
