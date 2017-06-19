From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac causes `nix-store --optimise` to fail
Date: Mon, 19 Jun 2017 12:18:54 +0000
Message-ID: <25819.c309422979@nixpkgs.nixlore.dev>
In-Reply-To: <25819@nixpkgs.nixlore.dev>
References: <25819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25819#issuecomment-309422979
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you remove the uchg bit on `/nix/store/.links/1666wf33g20gqagij48gmh2wk7vxq07kp0a0avqf13hyjfyii7wx`? That also needs to be removed, since otherwise the link count on that file cannot be changed, I think.
