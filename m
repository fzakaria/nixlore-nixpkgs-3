From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New lib.makeFullPerlPath function
Date: Fri, 17 Aug 2018 18:20:02 +0000
Message-ID: <45260.c413949173@nixpkgs.nixlore.dev>
In-Reply-To: <45260@nixpkgs.nixlore.dev>
References: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260#issuecomment-413949173
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your comments. On top of what you pointed out I realized that this code only goes 1 level deep for dependencies (oops). I rewrote the function after learning a few things and hope this is a better solution.
