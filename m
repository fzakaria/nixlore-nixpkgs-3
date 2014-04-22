From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Append extraConfig to the generated config
Date: Tue, 22 Apr 2014 23:33:42 +0000
Message-ID: <1610.c41108877@nixpkgs.nixlore.dev>
In-Reply-To: <1610@nixpkgs.nixlore.dev>
References: <1610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1610#issuecomment-41108877
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'm not sure how, but it definitely prepends the configuration. Regardless, now that mkOrder is back this isn't a problem as I can specify mkAfter for my sshd config without issue.
