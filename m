From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] transmission_4-qt: skip gui tests on darwin
Date: Fri, 01 Jan 2027 19:03:20 +0000
Message-ID: <609996.c8288603502@nixpkgs.nixlore.dev>
In-Reply-To: <609996@nixpkgs.nixlore.dev>
References: <609996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609996#issuecomment-8288603502
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 4.1.5 introduced another qt test that fails under sandbox. :( I'll fix it on master then backport both changes.
