From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Tue, 27 Feb 2018 08:52:55 +0000
Message-ID: <35622.c368791413@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-368791413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also if I revert the dhcpcd update, the test fails because the wrong ip address is assigned.
