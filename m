From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix typo that breaks resume
Date: Fri, 31 Jul 2015 14:00:29 +0000
Message-ID: <9056.c126700649@nixpkgs.nixlore.dev>
In-Reply-To: <9056@nixpkgs.nixlore.dev>
References: <9056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9056#issuecomment-126700649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The need for outside-environment variables is rather rare &ndash; I see mostly need for _local_ bindings (such as this mistyped iterator). The truth is I don't know about a suitable language+library for these kind of things.
