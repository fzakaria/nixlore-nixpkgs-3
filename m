From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: include patch to group dir symlinks with regular dirs
Date: Thu, 18 Jun 2020 19:56:52 +0000
Message-ID: <85064.c646274999@nixpkgs.nixlore.dev>
In-Reply-To: <85064@nixpkgs.nixlore.dev>
References: <85064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85064#issuecomment-646274999
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's generally done because the patch is important for its packaging in nixpkgs (e.g. it fixes an issue that affected its ability to be packaged by nixpkgs) or it's a security issue.
