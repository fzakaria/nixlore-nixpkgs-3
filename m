From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Tue, 02 Oct 2018 08:58:18 +0000
Message-ID: <47563.c426200330@nixpkgs.nixlore.dev>
In-Reply-To: <47563@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#issuecomment-426200330
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent!
So 10e865051548f39e8bff205ea09a648c49304d11 will allow actually making proper use of "Storage=auto".
Until now auto was essentially an alias of persistent ;-)
