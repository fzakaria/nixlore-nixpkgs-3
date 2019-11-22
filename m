From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Processing seems broken (again?)
Date: Fri, 22 Nov 2019 08:19:49 +0000
Message-ID: <73900.c557437105@nixpkgs.nixlore.dev>
In-Reply-To: <73900@nixpkgs.nixlore.dev>
References: <73900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73900#issuecomment-557437105
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the hash wasn't updated to the reflect the version. Try copy-pasting the "got" hash into the expression for "processing" in your NIX_PATH and see if that works for you.
