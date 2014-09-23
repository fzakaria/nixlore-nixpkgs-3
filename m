From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Update to 32.0.2.
Date: Tue, 23 Sep 2014 07:19:10 +0000
Message-ID: <4219.c56483809@nixpkgs.nixlore.dev>
In-Reply-To: <4219@nixpkgs.nixlore.dev>
References: <4219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4219#issuecomment-56483809
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking again, mozplugger was trying to build because it depends on firefox, not the other way around so it should be fairly safe to merge this considering it was broken before already.
