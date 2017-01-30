From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Mon, 30 Jan 2017 20:16:35 +0000
Message-ID: <22281.c276177482@nixpkgs.nixlore.dev>
In-Reply-To: <22281@nixpkgs.nixlore.dev>
References: <22281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281#issuecomment-276177482
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the fetch directive to the `fetchFromGithub` one, added myself to the maintainers list and added the line `maintainers = with stdenv.lib.maintainers; [ vifino ];` in the meta. Anything else I forgot?
