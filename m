From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Fri, 03 Apr 2020 08:09:49 +0000
Message-ID: <84160.c608294094@nixpkgs.nixlore.dev>
In-Reply-To: <84160@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#issuecomment-608294094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has moved from libqmatrixclient to libQuotient.

I thought it was just a rename. Could you please swtich the `libQuotient: init` commit to a:

`libqmatrixclient: rename to libQuotient` ?

Reference: https://github.com/quotient-im/libQuotient/commit/3d2b359b6766c008ba28f16737a9faee79043d07

Perhaps you should add that link to the commit message.
