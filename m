From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hipchat is missing libstdc++.so.6
Date: Sat, 30 Apr 2016 21:28:27 +0000
Message-ID: <15013.c215996503@nixpkgs.nixlore.dev>
In-Reply-To: <15013@nixpkgs.nixlore.dev>
References: <15013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15013#issuecomment-215996503
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Treewise sed patch at https://github.com/NixOS/nixpkgs/commit/87ebab128a466b6b3ac60711621ba6264cb7075a. Hipchat works, should hopefully also fix others.
