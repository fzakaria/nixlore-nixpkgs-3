From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Fri, 25 Dec 2026 18:13:45 +0000
Message-ID: <544657.rc5056472296@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5046756114@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5046756114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5056472296
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix

Hello! I've just updated the PR, so you can proceed with review

About the leak, I tried rebuilding with newer nixpkgs but there were still leaks. It might be possible that I forgot to actually update nixpkgs or something. I'll test again in a while
