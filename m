From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set operations on meta.platforms
Date: Tue, 18 Dec 2018 15:22:11 +0000
Message-ID: <52463.c448257098@nixpkgs.nixlore.dev>
In-Reply-To: <52463@nixpkgs.nixlore.dev>
References: <52463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52463#issuecomment-448257098
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your specific case I think you'd do `subtractLists platforms.i686 platforms.unix`
