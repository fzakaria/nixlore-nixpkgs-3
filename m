From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Sat, 14 Jan 2017 08:33:21 +0000
Message-ID: <21866.c272610508@nixpkgs.nixlore.dev>
In-Reply-To: <21866@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#issuecomment-272610508
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it only support one socket address at the time, the options should not allow to specify multiple. Picking the last socket does not make sense to me.
