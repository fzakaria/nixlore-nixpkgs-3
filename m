From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: 78.0.3904.108 -> 79.0.3945.79
Date: Sat, 14 Dec 2019 22:30:26 +0000
Message-ID: <75516.c565758785@nixpkgs.nixlore.dev>
In-Reply-To: <75516@nixpkgs.nixlore.dev>
References: <75516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75516#issuecomment-565758785
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have figured out that copying `/nix/store/cjvg10incaf6sag8z8v0sganlss4mf8q-libGL-1.2.0/lib/*` into `libexec/chromium/` makes Chromium's GL support work, now I just need to do something useful instead of that.
