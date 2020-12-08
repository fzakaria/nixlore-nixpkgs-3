From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Tue, 08 Dec 2020 22:42:52 +0000
Message-ID: <84189.r547685308@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#pullrequestreview-547685308
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like that you patched PeerTube itself (with ldap etc). Wouldn't it be a better idea to release this without and PR them to PeerTube itself and wait for it to get accepted there and then update here to have support for it?
