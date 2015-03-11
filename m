From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Wed, 11 Mar 2015 19:55:07 +0000
Message-ID: <6722.c78357561@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-78357561
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I say that a uid is "unused" if a group exists that has no corresponding user and vice versa for gids. You're right that "reserved" might be clearer. My reasoning was that "unused" implies "reserved", given the informal id number assignment rules.
