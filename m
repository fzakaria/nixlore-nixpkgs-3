From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Terraform 0.9.10
Date: Thu, 06 Jul 2017 10:33:57 +0000
Message-ID: <27003.c313360002@nixpkgs.nixlore.dev>
In-Reply-To: <27003@nixpkgs.nixlore.dev>
References: <27003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27003#issuecomment-313360002
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're using terraform 0.9.4 and terragrunt 0.12.15. If we're not OK keeping around old versions, can we at least expose a function that lets us just pass in a version + src hash in the normal case?
