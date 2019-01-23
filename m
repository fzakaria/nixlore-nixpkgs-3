From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Include extraGroups "wheel"
Date: Wed, 23 Jan 2019 23:51:29 +0000
Message-ID: <54519.c457012223@nixpkgs.nixlore.dev>
In-Reply-To: <54519@nixpkgs.nixlore.dev>
References: <54519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54519#issuecomment-457012223
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't sound good to allow `guest` user `sudo` access xD. Maybe rename example user (anything except root and guest)?
