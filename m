From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uninitialized values $priority & $oldPriority
Date: Wed, 27 Jan 2016 09:25:16 +0000
Message-ID: <12635.c175506841@nixpkgs.nixlore.dev>
In-Reply-To: <12635@nixpkgs.nixlore.dev>
References: <12635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12635#issuecomment-175506841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's some bug in `buildEnv`, I presume.
