From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ssm-session-manager-plugin: rename
Date: Fri, 15 May 2020 05:47:23 +0000
Message-ID: <87707.c629040918@nixpkgs.nixlore.dev>
In-Reply-To: <87707@nixpkgs.nixlore.dev>
References: <87707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87707#issuecomment-629040918
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just a ping on this one. I wanted to defer judgement to the more experienced maintainers that may be reading. I kept the attribute name the same to match the naming used in nixpkgs currently for the parent tool, but have updated the pname to match the wider packaging ecosystem (AUR in this case). 

Parent tool:
attribute: `ssm-agent`
pname: `amazon-ssm-agent`

This PR as it stands:
attribute: `ssm-session-manager-plugin`
pname: `aws-session-manager-plugin`
