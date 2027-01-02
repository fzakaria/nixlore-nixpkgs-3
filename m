From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant-custom-components.spook
Date: Sat, 02 Jan 2027 02:47:50 +0000
Message-ID: <609279.c8297146777@nixpkgs.nixlore.dev>
In-Reply-To: <609279@nixpkgs.nixlore.dev>
References: <609279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609279#issuecomment-8297146777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think those two tests should be disabled. We don't want to break spook whenever we update a Home Assistant dependency.
