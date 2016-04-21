From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: use a better relaxng validation tool #4966
Date: Thu, 21 Apr 2016 15:53:01 +0000
Message-ID: <14320.c212984067@nixpkgs.nixlore.dev>
In-Reply-To: <14320@nixpkgs.nixlore.dev>
References: <14320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14320#issuecomment-212984067
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar No we can't, because it would cause NixOS manual generation (and therefore any NixOS system closure) to depend on the JRE, which is an unacceptable amount of bloat. For Nixpkgs that doesn't matter because the manual is only built by Hydra or occasional developers.
