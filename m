From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1-init: add support for the ability of specify a name of squashfs image
Date: Tue, 01 Mar 2016 01:41:18 +0000
Message-ID: <9722.c190486338@nixpkgs.nixlore.dev>
In-Reply-To: <9722@nixpkgs.nixlore.dev>
References: <9722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9722#issuecomment-190486338
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change doesn't affect existing configs (barring potential syntax errors) and so could probably be merged without @edolstra's explicit approval, esp. seeing as they have not found it necessary to comment. I suppose the only point of contention is whether the use case occurs frequently enough to warrant the increase in code size. I have no use for this myself and so hesitate to merge without ACK from someone who might care.
