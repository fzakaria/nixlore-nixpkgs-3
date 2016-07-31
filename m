From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sun, 31 Jul 2016 20:50:10 +0000
Message-ID: <12895.c236455771@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-236455771
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we're using that in production on multiple hardware servers, KVM VMs, containers and our personal notebooks without any issues apart from sometimes needing to fix packages that aren't built on hydra. (nvidia drivers a few days ago on different hardware, after not needing to touch anything for a few weeks)
