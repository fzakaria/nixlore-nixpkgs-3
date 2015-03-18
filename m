From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] Switch default version of GNU Make to 4.x
Date: Wed, 18 Mar 2015 19:32:38 +0000
Message-ID: <4943.c83132228@nixpkgs.nixlore.dev>
In-Reply-To: <4943@nixpkgs.nixlore.dev>
References: <4943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4943#issuecomment-83132228
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the queue probably only contains darwin jobs.

Earlier today I was just thinking of Hydra only having two slots for darwin jobs, so the queue will soon overflow with them, maybe even blocking further evaluations (I'm unsure what it does if it's this unbalanced).
