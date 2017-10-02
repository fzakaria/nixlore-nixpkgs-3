From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gogs: fixed user creation if non-default user
Date: Mon, 02 Oct 2017 14:19:58 +0000
Message-ID: <30020.c333548671@nixpkgs.nixlore.dev>
In-Reply-To: <30020@nixpkgs.nixlore.dev>
References: <30020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30020#issuecomment-333548671
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This configuration does not parse, `users.users.git. = {` is not valid.
