From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build non-deterministically
Date: Fri, 14 Aug 2015 13:51:41 +0000
Message-ID: <9212.c131111498@nixpkgs.nixlore.dev>
In-Reply-To: <9212@nixpkgs.nixlore.dev>
References: <9212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9212#issuecomment-131111498
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, thanks a lot @dezgeg. Tested and pushed to staging. Some with Hydra admin privileges would better abort the useless (partial) intermediate rebuilds.
