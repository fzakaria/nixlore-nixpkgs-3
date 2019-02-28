From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2_hibernate_linux_agent: init at 1.0.0
Date: Thu, 28 Feb 2019 16:09:19 +0000
Message-ID: <53651.c468331621@nixpkgs.nixlore.dev>
In-Reply-To: <53651@nixpkgs.nixlore.dev>
References: <53651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53651#issuecomment-468331621
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could probably add `platforms = [ "x86_64-linux" ];` to the meta attribute if it's not supposed to work on aarch64.
