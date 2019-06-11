From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC causes kernel panic on kernel 4.19.48
Date: Tue, 11 Jun 2019 14:23:06 +0000
Message-ID: <62865.c500864495@nixpkgs.nixlore.dev>
In-Reply-To: <62865@nixpkgs.nixlore.dev>
References: <62865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62865#issuecomment-500864495
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the kernel panic is resolved by upgrading from 4.19.48 to 4.19.49.

unstable channel doesn't have the 4.19.49-compatible bcc 0.10.0 at the moment, but it should be there soon.
