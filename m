From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Thu, 14 Apr 2016 16:49:32 +0000
Message-ID: <14694.c210045152@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-210045152
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an idea right now to instead define `out`, `lib`, `dev` and `bin` everywhere, aliasing them as needed for packages that are not splitted. What do you think?
