From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some trivial enhancements to startkde
Date: Thu, 19 Mar 2015 14:59:16 +0000
Message-ID: <6891.c83616121@nixpkgs.nixlore.dev>
In-Reply-To: <6891@nixpkgs.nixlore.dev>
References: <6891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6891#issuecomment-83616121
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra KDE provides startkde in plasma-workspace now. The script they provide must be heavily modified to work on NixOS. Rather than maintaining a big diff, I thought it would be easier just to package the modified script separately.
