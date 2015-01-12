From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellng: Compile Setup.hs with core packages
Date: Mon, 12 Jan 2015 20:11:30 +0000
Message-ID: <5731.c69636940@nixpkgs.nixlore.dev>
In-Reply-To: <5731@nixpkgs.nixlore.dev>
References: <5731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5731#issuecomment-69636940
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, `Setup.hs` cannot include any of the non-standard build inputs. I don't think that's feasible.
