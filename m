From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLASSPATH not set
Date: Mon, 21 Sep 2015 08:25:59 +0000
Message-ID: <9847.c141906187@nixpkgs.nixlore.dev>
In-Reply-To: <9847@nixpkgs.nixlore.dev>
References: <9847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9847#issuecomment-141906187
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken in our OpenJDK 8 package. It's fixed in b0fd35e17482d72772b245cb779bffcc198d2c4e.
