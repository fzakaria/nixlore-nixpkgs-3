From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 20:18:36 +0000
Message-ID: <22098.c289891549@nixpkgs.nixlore.dev>
In-Reply-To: <22098@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#issuecomment-289891549
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: SourceKit apparently builds on Linux but  currently requires building Swift /twice/:

https://github.com/apple/swift/pull/3594#issuecomment-234169759

Just an FYI so if anyone wants to add it AFAIK it shouldn't be difficult just a lot more building, at least until they do the necessary build refactoring upstream.
