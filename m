From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exim: add SPF support (+ init libspf2 at 1.2.10)
Date: Thu, 22 Aug 2019 16:31:01 +0000
Message-ID: <67263.c523979843@nixpkgs.nixlore.dev>
In-Reply-To: <67263@nixpkgs.nixlore.dev>
References: <67263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67263#issuecomment-523979843
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a good idea to enable it by default as it's (as you said) really common and exim options which aren't enabled by default tend to break over updates as they are not automatically tested.
