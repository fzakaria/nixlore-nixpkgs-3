From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Thu, 09 Mar 2017 21:31:58 +0000
Message-ID: <15516.c285489941@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-285489941
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The #14394 fix broke my setup and I could not boot NixOS 17.03. I used packageOverrides on lvm2 to get it working again.
