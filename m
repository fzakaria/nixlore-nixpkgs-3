From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make local udev rules higher prioritized
Date: Thu, 18 Feb 2016 18:27:43 +0000
Message-ID: <13059.c185848431@nixpkgs.nixlore.dev>
In-Reply-To: <13059@nixpkgs.nixlore.dev>
References: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059#issuecomment-185848431
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I see the problem. What do you think of replacing `extraRules` with `extraPreRules` and `extraPostRules`? This would prevent further confusion like mine and in #10646.
