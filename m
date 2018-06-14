From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Thu, 14 Jun 2018 20:35:27 +0000
Message-ID: <41703.c397429800@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-397429800
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `$PATH` didn't have all the necessary directories, and neither does `$LD_LIBRARY_PATH` (missing `libGL` and `libXdamage`). I'm going to go and piecemeal add all of the necessary ones, but is there a reason these wouldn't be set right? Can I fix that easily?
