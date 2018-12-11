From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.02.177 -> 2.03.01
Date: Tue, 11 Dec 2018 21:48:52 +0000
Message-ID: <51756.c446375136@nixpkgs.nixlore.dev>
In-Reply-To: <51756@nixpkgs.nixlore.dev>
References: <51756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51756#issuecomment-446375136
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far it looks like  `osquery` is the only package not ready lvm2-2.03.x. Makes sense to add 2.02.183 as a legacy version. We can keep a legacy version until `osquery` is updated.
