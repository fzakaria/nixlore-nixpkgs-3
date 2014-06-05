From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Thu, 05 Jun 2014 19:19:08 +0000
Message-ID: <2837.c45262232@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45262232
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unsafeUpdates`? (Taking inspiration from Haskell :-) I think it's good to signify that this should only be used for very tiny updates and not to save building time whenever you want to change something.
