From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gImageReader fixed missing Icons
Date: Fri, 08 Feb 2019 17:04:01 +0000
Message-ID: <55451.c461872981@nixpkgs.nixlore.dev>
In-Reply-To: <55451@nixpkgs.nixlore.dev>
References: <55451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55451#issuecomment-461872981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently not settled issue. On one hand, having `adwaita-icon-theme` in the expression will make the icons work even when the user has no icons installed; on the other hand, it will require people using different theme to have Adwaita in the closure. See also discussion in https://github.com/NixOS/nixpkgs/pull/43150

Also, if you choose the first option, `defaultIconTheme` is deprecated alias, you should use `adwaita-icon-theme` directly.
