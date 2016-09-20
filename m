From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Output indices
Date: Tue, 20 Sep 2016 18:27:05 +0000
Message-ID: <18760.c248389284@nixpkgs.nixlore.dev>
In-Reply-To: <18760@nixpkgs.nixlore.dev>
References: <18760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18760#issuecomment-248389284
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I fail to see the advantage here. Why is it easier to have a `outputIndex` output (which could be incorrect, missing, etc), rather than have the index generator simply list the _actual_ contents of the package?
