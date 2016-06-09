From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] io: 2013.12.04 -> 2015.11.11
Date: Thu, 09 Jun 2016 10:47:24 +0000
Message-ID: <16061.c224860891@nixpkgs.nixlore.dev>
In-Reply-To: <16061@nixpkgs.nixlore.dev>
References: <16061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16061#issuecomment-224860891
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further investigation, it seems that there is something specific to a VM happening here. Checked the build in a NixOS installation on a Macbook Pro, and the build completed just fine, with IoAsyncRequestInit.c generation compiling really fast.
