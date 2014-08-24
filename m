From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: Add service user ids
Date: Sun, 24 Aug 2014 09:54:10 +0000
Message-ID: <3746.c53186237@nixpkgs.nixlore.dev>
In-Reply-To: <3746@nixpkgs.nixlore.dev>
References: <3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3746#issuecomment-53186237
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like we need a better system than forcing users to come up with their own uids for each daemon on their system. It just doesn't scale nicely. Wouldn't it be frustrating to set this for each service and manage the uids across many machines?
