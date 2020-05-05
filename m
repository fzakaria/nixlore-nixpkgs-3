From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdc: init at 9.3.0
Date: Tue, 05 May 2020 10:07:42 +0000
Message-ID: <69144.c623967607@nixpkgs.nixlore.dev>
In-Reply-To: <69144@nixpkgs.nixlore.dev>
References: <69144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69144#issuecomment-623967607
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased again, and built it using NixOS this time. I found I had to make another addition to the wrapper to make sure zlib is available when the compiler is invoked.
