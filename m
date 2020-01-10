From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: symlink apache configuration to /etc/httpd/httpd.conf for use in the apachectl command
Date: Fri, 10 Jan 2020 13:13:26 +0000
Message-ID: <77326.r341152953@nixpkgs.nixlore.dev>
In-Reply-To: <77326@nixpkgs.nixlore.dev>
References: <77326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77326#pullrequestreview-341152953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am not particularly happy about the introduction of an impure global path, but I am not sure what would be a better way to accomplish the goal, i.e. allowing users to run `apachectl configtest`. If anyone has a better idea, I'd love to hear it. In the absence of suggestions, I suppose we could go this route.

Reviewed-by: peti <peti@users.noreply.github.com>
