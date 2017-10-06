From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildStackProject in nix-build
Date: Fri, 06 Oct 2017 20:52:19 +0000
Message-ID: <30072.c334867072@nixpkgs.nixlore.dev>
In-Reply-To: <30072@nixpkgs.nixlore.dev>
References: <30072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30072#issuecomment-334867072
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Except for the `preferLocalBuild` thing, which to me looks orthogonal to the other changes, and could be discussed separately. cc @YPares
