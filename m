From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix "batch" command on NixOS
Date: Sat, 14 Oct 2017 21:11:15 +0000
Message-ID: <30423.c336667742@nixpkgs.nixlore.dev>
In-Reply-To: <30423@nixpkgs.nixlore.dev>
References: <30423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30423#issuecomment-336667742
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also remove "batch" from the from the list of programs to be wrapped in the atd service module. It probably never worked in the first place and now doesn't serve a purpose.
