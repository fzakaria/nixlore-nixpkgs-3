From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix enableNumpy option
Date: Sat, 29 Feb 2020 17:52:37 +0000
Message-ID: <81313.c592973879@nixpkgs.nixlore.dev>
In-Reply-To: <81313@nixpkgs.nixlore.dev>
References: <81313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81313#issuecomment-592973879
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that didn't work. The blender links to the python interpreter directly so our wrappers don't have any effect. I will revert back to wrapping blender itself.
