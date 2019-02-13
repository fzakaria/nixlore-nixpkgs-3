From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gImageReader fixed missing Icons
Date: Wed, 13 Feb 2019 21:33:23 +0000
Message-ID: <55451.c463381460@nixpkgs.nixlore.dev>
In-Reply-To: <55451@nixpkgs.nixlore.dev>
References: <55451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55451#issuecomment-463381460
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is currently not settled issue. On one hand, having `adwaita-icon-theme` in the expression will make the icons work even when the user has no icons installed; on the other hand, it will require people using different theme to have Adwaita in the closure. See also discussion in #43150
> 
> Also, if you choose the first option, `defaultIconTheme` is deprecated alias, you should use `adwaita-icon-theme` directly.

Do you have a suggestion for a more holistic fix?
