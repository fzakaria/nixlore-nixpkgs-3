From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: build everything on Darwin
Date: Tue, 11 Jun 2019 20:36:15 +0000
Message-ID: <62992.c501012786@nixpkgs.nixlore.dev>
In-Reply-To: <62992@nixpkgs.nixlore.dev>
References: <62992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62992#issuecomment-501012786
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just amended the commit with an `installCheckPhase`.  This changes the hash of the NixOS build.
