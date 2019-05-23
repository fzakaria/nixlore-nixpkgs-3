From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Thu, 23 May 2019 02:52:13 +0000
Message-ID: <61883.c495047852@nixpkgs.nixlore.dev>
In-Reply-To: <61883@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#issuecomment-495047852
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ After a quick review it looks like this will make existing installs lose all data if custom directories were specified. Is this correct?
