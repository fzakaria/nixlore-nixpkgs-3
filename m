From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: support the client only in darwin
Date: Wed, 23 Sep 2015 20:00:10 +0000
Message-ID: <10020.c142711921@nixpkgs.nixlore.dev>
In-Reply-To: <10020@nixpkgs.nixlore.dev>
References: <10020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10020#issuecomment-142711921
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe should be implemented as a `clientOnly` argument that gets overridden to `true` on darwin and  possibly other environments when the server wouldn't work?
