From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: use frozen cargo fetches
Date: Sun, 22 Jan 2017 17:15:01 +0000
Message-ID: <22021.c274344059@nixpkgs.nixlore.dev>
In-Reply-To: <22021@nixpkgs.nixlore.dev>
References: <22021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22021#issuecomment-274344059
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by upgrading `heatseeker`. The dependencies were not properly locked before.
