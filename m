From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Thu, 05 Dec 2019 18:19:54 +0000
Message-ID: <75054.c562251232@nixpkgs.nixlore.dev>
In-Reply-To: <75054@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#issuecomment-562251232
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found that I need to rewrite source fetching, from fetchGit to fetchFromGitHub with submodules. (fixed)
